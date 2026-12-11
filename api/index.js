const store = globalThis.__kaitunApiStore || new Map();
globalThis.__kaitunApiStore = store;

const fullMoonStore = globalThis.__kaitunFullMoonStore || new Map();
globalThis.__kaitunFullMoonStore = fullMoonStore;

const turnStore = globalThis.__kaitunTurnStore || new Map();
globalThis.__kaitunTurnStore = turnStore;

const v3Store = globalThis.__kaitunV3Store || new Map();
globalThis.__kaitunV3Store = v3Store;

const FULLMOON_TTL_SEC = 15 * 60; // Giữ bản ghi server tối đa 15 phút nếu không cập nhật
const V3_SIGNAL_TTL_SEC = 10; // Tín hiệu bật V3 chỉ có hiệu lực trong 10 giây

// Chu kỳ ngày/đêm & chu kỳ trăng trong game (1 ngày+đêm ~ 1320s = 22 phút, mỗi giờ game ~ 55s)
const SEC_PER_DAY_CYCLE = 1320;
const SEC_PER_GAME_HOUR = 55;
const NIGHT_DURATION_SEC = 715; // Từ 16:00 -> 05:00 = 13 giờ game (~12 phút trời tối)
const FULL_8_NIGHTS_SEC = SEC_PER_DAY_CYCLE * 8; // 10560s (~176 phút) cho 1 vòng 8 đêm quay lại Full Moon

const MOON_PHASE_LABELS = {
  1: "New Moon",
  2: "Waxing Crescent",
  3: "First Quarter",
  4: "Waxing Gibbous",
  5: "Full Moon",
  6: "Waning Gibbous",
  7: "Third Quarter",
  8: "Waning Crescent",
};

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

// Kiểm tra giờ game có đang là trời tối hay không (16:00 -> 05:00)
function isNightClock(clockTime) {
  const c = Number(clockTime);
  if (Number.isNaN(c)) return false;
  return c >= 16 || c < 5;
}

// Chuẩn hóa pha trăng từ số (1..8 hoặc 0..7) hoặc mô tả hình ảnh/tên pha trăng (nửa trăng, trăng khuyết, trăng tròn...)
function normalizeMoonPhase(moonPhase, moonShape) {
  if (moonPhase !== undefined && moonPhase !== null && moonPhase !== "") {
    const n = Number(moonPhase);
    if (!Number.isNaN(n)) {
      // Hỗ trợ cả thang 0..7 (0 = New Moon, 4 = Full Moon) hoặc 1..8 (1 = New Moon, 5 = Full Moon)
      if (n >= 1 && n <= 8) return Math.round(n);
      if (n === 0) return 1;
    }
  }
  const label = String(moonShape || "").toLowerCase().trim();
  if (!label) return null;
  if (label.includes("full") || label.includes("trăng tròn") || label.includes("4/4")) return 5;
  if (label.includes("waning gibbous") || label.includes("khuyết dần") || label.includes("khuyết cuối")) return 6;
  if (label.includes("third quarter") || label.includes("last quarter") || label.includes("bán nguyệt cuối") || label.includes("nửa trăng cuối")) return 7;
  if (label.includes("waning crescent") || label.includes("lưỡi liềm cuối")) return 8;
  if (label.includes("new moon") || label.includes("không trăng") || label.includes("trăng non") || label.includes("0/4")) return 1;
  if (label.includes("waxing crescent") || label.includes("lưỡi liềm đầu") || label.includes("trăng lưỡi liềm")) return 2;
  if (label.includes("first quarter") || label.includes("bán nguyệt đầu") || label.includes("nửa trăng") || label.includes("half moon")) return 3;
  if (label.includes("waxing gibbous") || label.includes("khuyết đầu") || label.includes("trăng khuyết") || label.includes("gibbous")) return 4;
  return null;
}

function getMoonLabel(moonPhase, fallbackLabel) {
  if (fallbackLabel && String(fallbackLabel).trim()) {
    return String(fallbackLabel).trim();
  }
  if (moonPhase && MOON_PHASE_LABELS[moonPhase]) {
    return MOON_PHASE_LABELS[moonPhase];
  }
  return "Unknown";
}

// Tính cửa sổ thời gian bắt đầu & kết thúc đêm Full Moon gần nhất dựa trên clockTime, pha trăng và sáng/tối
function computeFullMoonWindow(clockTime, moonPhase, reportedAt, isNightFlag) {
  const clock = Number.isNaN(Number(clockTime)) ? 12 : Number(clockTime);
  const nightNow = typeof isNightFlag === "boolean" ? isNightFlag : isNightClock(clock);
  const phase = typeof moonPhase === "number" && !Number.isNaN(moonPhase) ? moonPhase : null;

  // Ước lượng số giây đã trôi qua kể từ mốc đầu đêm (16:00) của chu kỳ hiện tại
  const hoursSince16 = clock >= 16 ? (clock - 16) : (clock + 8);
  const currentNightStartAt = Number(reportedAt || Math.floor(Date.now() / 1000)) - Math.floor(hoursSince16 * SEC_PER_GAME_HOUR);

  let nightsOffset = 0;
  if (phase !== null) {
    if (phase === 5) {
      // Đang ở chu kỳ của Full Moon: nếu đang tối thì đêm nay luôn, nếu đã qua đêm sang sáng thì đợi vòng tiếp theo
      nightsOffset = nightNow ? 0 : 8;
    } else if (phase < 5) {
      nightsOffset = Math.max(1, 5 - phase);
    } else {
      nightsOffset = Math.max(1, (8 - phase) + 5);
    }
  } else {
    nightsOffset = nightNow ? 0 : 1;
  }

  const fmStartAt = currentNightStartAt + nightsOffset * SEC_PER_DAY_CYCLE;
  const fmEndAt = fmStartAt + NIGHT_DURATION_SEC;
  return { fmStartAt, fmEndAt, nightNow, phase, nightsUntilFullMoon: nightsOffset };
}

// Tự động cập nhật theo thời gian thực: nếu đêm FM đã trôi qua thì tự cộng vòng 8 đêm tiếp theo
function evaluateServerMoonState(item, nowSec) {
  let fmStartAt = Number(item.fmStartAt || nowSec);
  let fmEndAt = Number(item.fmEndAt || (fmStartAt + NIGHT_DURATION_SEC));

  if (nowSec >= fmEndAt) {
    const passedCycles = Math.floor((nowSec - fmEndAt) / FULL_8_NIGHTS_SEC) + 1;
    fmStartAt += passedCycles * FULL_8_NIGHTS_SEC;
    fmEndAt += passedCycles * FULL_8_NIGHTS_SEC;
  }

  const isNightWindow = nowSec >= fmStartAt && nowSec < fmEndAt;
  const isFullMoonPhase = Number(item.moonPhase) === 5 || Boolean(item.rawFullmoon);
  const readyNow = Boolean(isNightWindow && isFullMoonPhase);
  const secondsUntilFullMoon = readyNow ? 0 : Math.max(0, fmStartAt - nowSec);
  const secondsLeftInNight = isNightWindow ? Math.max(0, fmEndAt - nowSec) : 0;

  return {
    fmStartAt,
    fmEndAt,
    isNight: isNightWindow,
    period: isNightWindow ? "night" : "day",
    fullmoon: readyNow,
    readyNow,
    secondsUntilFullMoon,
    secondsLeftInNight,
  };
}

function cleanFullMoonServers(nowSec) {
  const valid = [];
  for (const [jobid, item] of fullMoonStore.entries()) {
    if (!item || Number(item.players || 0) >= 200) {
      fullMoonStore.delete(jobid);
      continue;
    }
    if (nowSec - Number(item.time || 0) > FULLMOON_TTL_SEC) {
      fullMoonStore.delete(jobid);
      continue;
    }

    const evalState = evaluateServerMoonState(item, nowSec);
    item.fmStartAt = evalState.fmStartAt;
    item.fmEndAt = evalState.fmEndAt;
    item.isNight = evalState.isNight;
    item.period = evalState.period;
    item.fullmoon = evalState.fullmoon;
    item.readyNow = evalState.readyNow;
    item.secondsUntilFullMoon = evalState.secondsUntilFullMoon;
    item.secondsLeftInNight = evalState.secondsLeftInNight;

    valid.push({
      ...item,
      ...evalState,
    });
  }

  // Lọc server đang tối + Full Moon lên trước, sau đó sắp xếp theo thời gian đếm ngược tới FM tăng dần
  valid.sort((a, b) => {
    if (a.readyNow !== b.readyNow) return a.readyNow ? -1 : 1;
    return Number(a.secondsUntilFullMoon || 0) - Number(b.secondsUntilFullMoon || 0);
  });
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

  // 2. Endpoint danh sách server & trạng thái chu kỳ trăng (?type=fullmoon hoặc /fullmoon)
  if (type === "fullmoon" || url.includes("/fullmoon")) {
    if (req.method === "POST") {
      const body = parseBody(req);
      const jobid = String(body.jobid || body.joinId || "").trim();
      if (!jobid) {
        return res.status(400).json({ ok: false, error: "Missing jobid" });
      }

      const players = Number(body.players || 0);
      const isFullServer = body.full === true || body.delete === true || body.action === "delete" || players >= 200;

      // Xóa ngay trên API nếu join không thành công hoặc server full 200
      if (isFullServer) {
        fullMoonStore.delete(jobid);
        return res.status(200).json({ ok: true, deleted: jobid, servers: cleanFullMoonServers(nowSec) });
      }

      const reportedAt = Number(body.time || body.reportedAt || nowSec);
      const clockTime = body.clockTime !== undefined ? Number(body.clockTime) : 12;
      const moonPhase = normalizeMoonPhase(body.moonPhase, body.moonShape || body.moonLabel || body.moonName);
      const moonName = getMoonLabel(moonPhase, body.moonName || body.moonLabel);
      const rawNight = typeof body.isNight === "boolean" ? body.isNight : isNightClock(clockTime);
      const { fmStartAt, fmEndAt, nightsUntilFullMoon } = computeFullMoonWindow(clockTime, moonPhase, reportedAt, rawNight);

      const baseRecord = {
        jobid,
        joinId: jobid,
        placeid: String(body.placeid || "7449423635"),
        players,
        moonPhase,
        moonName,
        moonTextureId: String(body.moonTextureId || ""),
        clockTime,
        rawFullmoon: Boolean(body.fullmoon),
        nightsUntilFullMoon,
        reportedBy: String(body.user || req.query?.user || ""),
        time: reportedAt,
        fmStartAt,
        fmEndAt,
      };

      const evalState = evaluateServerMoonState(baseRecord, nowSec);
      const entry = {
        ...baseRecord,
        ...evalState,
      };

      // Nhận mọi server hợp lệ (< 200 người), để web/API tự phân loại và đếm ngược
      fullMoonStore.set(jobid, entry);
      return res.status(200).json({ ok: true, data: entry });
    }

    if (req.method === "GET") {
      const servers = cleanFullMoonServers(nowSec);
      const readyServers = servers.filter((s) => s.readyNow === true);
      return res.status(200).json({ ok: true, now: nowSec, readyServers, servers });
    }

    return res.status(405).json({ ok: false, error: "Method not allowed" });
  }

  // 3. Endpoint gốc đồng bộ Acc Main & Acc Help (?user=<username> hoặc body.user tự động theo script)
  const body = req.method === "POST" ? parseBody(req) : {};
  const user = String(req.query?.user || body.user || "").trim();
  if (!user) {
    return res.status(400).json({ ok: false, error: "Missing user" });
  }

  if (req.method === "POST") {
    const jobid = String(body.jobid || "").trim();
    const placeid = String(body.placeid || "");
    const time = Number(body.time || body.updatedAt || nowSec);
    const clockTime = body.clockTime !== undefined ? Number(body.clockTime) : 12;
    const moonPhase = normalizeMoonPhase(body.moonPhase, body.moonShape || body.moonLabel || body.moonName);
    const moonName = getMoonLabel(moonPhase, body.moonName || body.moonLabel);
    const isNight = typeof body.isNight === "boolean" ? body.isNight : isNightClock(clockTime);
    const period = isNight ? "night" : "day";
    const fullmoon = Boolean((body.fullmoon || moonPhase === 5) && isNight);
    const trialStatus = String(body.trialStatus || "");
    const players = Number(body.players || 0);
    const { fmStartAt, fmEndAt, nightsUntilFullMoon } = computeFullMoonWindow(clockTime, moonPhase, time, isNight);

    const entry = {
      user,
      jobid,
      placeid,
      players,
      time,
      clockTime,
      moonPhase,
      moonName,
      moonTextureId: String(body.moonTextureId || ""),
      isNight,
      period,
      fullmoon,
      nightsUntilFullMoon,
      trialStatus,
    };

    store.set(user, entry);

    // Tự động lưu bất kỳ server nào (< 200 người) vào store để web tự theo dõi & đếm ngược
    if (jobid && players < 200) {
      const baseRecord = {
        jobid,
        joinId: jobid,
        placeid: placeid || "7449423635",
        players,
        moonPhase,
        moonName,
        moonTextureId: String(body.moonTextureId || ""),
        clockTime,
        rawFullmoon: Boolean(body.fullmoon || moonPhase === 5),
        nightsUntilFullMoon,
        reportedBy: user,
        time,
        fmStartAt,
        fmEndAt,
      };
      const evalState = evaluateServerMoonState(baseRecord, nowSec);
      fullMoonStore.set(jobid, {
        ...baseRecord,
        ...evalState,
      });
    }

    return res.status(200).json({ ok: true, data: entry });
  }

  if (req.method === "GET") {
    // Hỗ trợ liệt kê nhanh tất cả acc đang hoạt động nếu gọi ?user=all
    if (user.toLowerCase() === "all") {
      const users = {};
      for (const [k, v] of store.entries()) {
        users[k] = v;
      }
      return res.status(200).json({ ok: true, now: nowSec, count: store.size, users });
    }

    const data = store.get(user) || null;
    return res.status(200).json({ ok: true, data });
  }

  return res.status(405).json({ ok: false, error: "Method not allowed" });
};
