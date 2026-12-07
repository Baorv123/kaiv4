const store = globalThis.__kaitunApiStore || new Map();
globalThis.__kaitunApiStore = store;

module.exports = function handler(req, res) {
  res.setHeader("Access-Control-Allow-Origin", "*");
  res.setHeader("Access-Control-Allow-Methods", "GET, POST, OPTIONS");
  res.setHeader("Access-Control-Allow-Headers", "Content-Type");

  if (req.method === "OPTIONS") {
    return res.status(200).end();
  }

  const user = String(req.query?.user || "").trim();
  if (!user) {
    return res.status(400).json({ ok: false, error: "Missing user" });
  }

  if (req.method === "POST") {
    let body = req.body;
    if (typeof body === "string") {
      try {
        body = JSON.parse(body);
      } catch {
        body = {};
      }
    }
    body = body && typeof body === "object" ? body : {};

    const entry = {
      jobid: String(body.jobid || ""),
      placeid: String(body.placeid || ""),
      time: Number(body.time || Math.floor(Date.now() / 1000)),
      fullmoon: Boolean(body.fullmoon),
      trialStatus: String(body.trialStatus || ""),
    };

    store.set(user, entry);
    return res.status(200).json({ ok: true, data: entry });
  }

  if (req.method === "GET") {
    const data = store.get(user) || null;
    return res.status(200).json({ ok: true, data });
  }

  return res.status(405).json({ ok: false, error: "Method not allowed" });
};
