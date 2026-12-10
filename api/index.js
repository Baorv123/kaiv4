const store = globalThis.__kaitunApiStore || new Map();
globalThis.__kaitunApiStore = store;

const fullMoonStore = globalThis.__kaitunFullMoonStore || new Map();
globalThis.__kaitunFullMoonStore = fullMoonStore;

const turnStore = globalThis.__kaitunTurnStore || new Map();
globalThis.__kaitunTurnStore = turnStore;

const v3Store = globalThis.__kaitunV3Store || new Map();
globalThis.__kaitunV3Store = v3Store;

const FULLMOON_TTL_SEC = 15 * 60; // Giữ server Full Moon trong 15 phút
const V3_SIGNAL_TTL_SEC = 10; // Tín hiệu bật V3 chỉ có hiệu lực trong 10 giây

function parseBody(req) {
  let body = req.body;
  if (typeof body === "string") {
    try {
      body = JSON.parse(body);
    } catch {
      body = {};
    }
  }
  return body && typeof body === "object" ? body : {};
}

function cleanFullMoonServers(nowSec) {
  const valid = [];
  for (const [jobid, item] of fullMoonStore.entries()) {
    if (!item || nowSec - Number(item.time || 0) > FULLMOON_TTL_SEC) {
      fullMoonStore.delete(jobid);
    } else {
      valid.push(item);
    }
  }
  valid.sort((a, b) => Number(b.time || 0) - Number(a.time || 0));
  return valid;
}

function getActiveV3Signal(key, nowSec) {
  const item = v3Store.get(key);
  if (!item) return null;
  if (nowSec - Number(item.time || 0) > V3_SIGNAL_TTL_SEC) {
    v3Store.delete(key);
    return null;
  }
  return item;
}

module.exports = function handler(req, res) {
  res.setHeader("Access-Control-Allow-Origin", "*");
  res.setHeader("Access-Control-Allow-Methods", "GET, POST, OPTIONS");
  res.setHeader("Access-Control-Allow-Headers", "Content-Type");

  if (req.method === "OPTIONS") {
    return res.status(200).end();
  }

  const nowSec = Math.floor(Date.now() / 1000);
  const url = String(req.url || "");
  const type = String(req.query?.type || "").trim().toLowerCase();

  // 0. Endpoint đồng bộ bật tộc V3 (?type=v3 hoặc /v3)
  if (type === "v3" || url.includes("/v3")) {
    if (req.method === "POST") {
      const body = parseBody(req);
      const targetKey = String(
        body.jobid || body.key || body.room || req.query?.jobid || req.query?.key || "global"
      ).trim();

      const trigger = body.trigger !== false;
      const entry = {
        key: targetKey,
        trigger,
        triggeredBy: String(body.user || req.query?.user || ""),
        time: Number(body.time || nowSec),
        seq: Number(body.seq || nowSec),
      };

      if (trigger) {
        v3Store.set(targetKey, entry);
      } else {
        v3Store.delete(targetKey);
      }

      return res.status(200).json({ ok: true, active: trigger, data: entry });
    }

    if (req.method === "GET") {
      const targetKey = String(req.query?.jobid || req.query?.key || req.query?.room || "global").trim();
      const activeSignal = getActiveV3Signal(targetKey, nowSec) || getActiveV3Signal("global", nowSec);
      return res.status(200).json({
        ok: true,
        active: Boolean(activeSignal && activeSignal.trigger),
        data: activeSignal || null,
      });
    }

    return res.status(405).json({ ok: false, error: "Method not allowed" });
  }

  // 1. Hỗ trợ Turn API (/api/turn/<key> hoặc ?type=turn&key=<key>)
  const turnMatch = url.match(/\/turn\/([^/?#]+)/);
  if (turnMatch || type === "turn") {
    const turnKey = decodeURIComponent(
      (turnMatch && turnMatch[1]) || String(req.query?.key || "default")
    ).trim();

    if (req.method === "POST") {
      const body = parseBody(req);
      const turnVal = Math.max(1, Number(body.turn) || 1);
      turnStore.set(turnKey, turnVal);
      return res.status(200).json({ ok: true, key: turnKey, turn: turnVal });
    }

    if (req.method === "GET") {
      const turnVal = turnStore.get(turnKey) || 1;
      return res.status(200).json({ ok: true, key: turnKey, turn: turnVal });
    }

    return res.status(405).json({ ok: false, error: "Method not allowed" });
  }

  // 2. Endpoint danh sách server Full Moon (?type=fullmoon hoặc /fullmoon)
  if (type === "fullmoon" || url.includes("/fullmoon")) {
    if (req.method === "POST") {
      const body = parseBody(req);
      const jobid = String(body.jobid || body.joinId || "").trim();
      if (!jobid) {
        return res.status(400).json({ ok: false, error: "Missing jobid" });
      }
      const entry = {
        jobid,
        joinId: jobid,
        placeid: String(body.placeid || "7449423635"),
        players: Number(body.players || 0),
        fullmoon: body.fullmoon !== false,
        reportedBy: String(body.user || req.query?.user || ""),
        time: Number(body.time || nowSec),
      };
      if (entry.fullmoon) {
        fullMoonStore.set(jobid, entry);
      } else {
        fullMoonStore.delete(jobid);
      }
      return res.status(200).json({ ok: true, data: entry });
    }

    if (req.method === "GET") {
      const servers = cleanFullMoonServers(nowSec);
      return res.status(200).json({ ok: true, servers });
    }

    return res.status(405).json({ ok: false, error: "Method not allowed" });
  }

  // 3. Endpoint gốc đồng bộ Acc Main & Acc Help (?user=<username>)
  const user = String(req.query?.user || "").trim();
  if (!user) {
    return res.status(400).json({ ok: false, error: "Missing user" });
  }

  if (req.method === "POST") {
    const body = parseBody(req);
    const jobid = String(body.jobid || "").trim();
    const placeid = String(body.placeid || "");
    const time = Number(body.time || nowSec);
    const fullmoon = Boolean(body.fullmoon);
    const trialStatus = String(body.trialStatus || "");

    const entry = {
      jobid,
      placeid,
      time,
      fullmoon,
      trialStatus,
    };

    store.set(user, entry);

    // Tự động lưu server vào pool Full Moon nếu acc đang ở server Full Moon
    if (fullmoon && jobid) {
      fullMoonStore.set(jobid, {
        jobid,
        joinId: jobid,
        placeid: placeid || "7449423635",
        players: Number(body.players || 0),
        fullmoon: true,
        reportedBy: user,
        time,
      });
    }

    return res.status(200).json({ ok: true, data: entry });
  }

  if (req.method === "GET") {
    const data = store.get(user) || null;
    return res.status(200).json({ ok: true, data });
  }

  return res.status(405).json({ ok: false, error: "Method not allowed" });
};
