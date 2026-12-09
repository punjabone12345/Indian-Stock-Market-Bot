export default async function handler(req, res) {
  try {
    const controller = new AbortController();
    const timeout = setTimeout(() => controller.abort(), 50000);

    const response = await fetch(
      'https://indian-stock-market-bot-1.onrender.com/api/bot/send-morning-alert',
      {
        method: 'POST',
        signal: controller.signal,
      }
    );
    clearTimeout(timeout);

    const text = await response.text();
    return res.status(200).json({
      ok: response.ok,
      renderStatus: response.status,
      body: text,
    });
  } catch (err) {
    return res.status(500).json({
      ok: false,
      error: err?.message || 'Failed to trigger Render morning alert',
    });
  }
}
