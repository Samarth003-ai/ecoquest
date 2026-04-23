const router = require('express').Router();
const axios = require('axios');
const auth = require('../middleware/auth');
const Action = require('../models/Action');
const User = require('../models/User');

const GROQ_URL = 'https://api.groq.com/openai/v1/chat/completions';

// ─── HELPER: call Groq (free, OpenAI-compatible) ─────
async function askAI(prompt) {
  const response = await axios.post(
    GROQ_URL,
    {
      model: 'llama-3.1-8b-instant',
      messages: [{ role: 'user', content: prompt }],
      max_tokens: 200,
    },
    {
      headers: {
        Authorization: `Bearer ${process.env.GROQ_API_KEY}`,
        'Content-Type': 'application/json',
      },
    }
  );
  return response.data.choices[0].message.content;
}

// ─── CHATBOT ──────────────────────────────────────────
// POST /ai/chat
// Body: { message: "how can I reduce plastic?" }
router.post('/chat', auth, async (req, res) => {
  try {
    const { message } = req.body;

    if (!message) {
      return res.status(400).json({ error: 'message is required' });
    }

    const prompt = `You are EcoBot, a friendly sustainability assistant inside a gamified eco-tracking app called EcoQuest.
The user earns points by logging eco-friendly actions like cycling, recycling, planting trees, saving energy, eating veg meals, and taking short showers.
Answer in 2-3 short sentences. Be encouraging, practical, and friendly. Keep the tone positive and motivating.

User question: ${message}`;

    const reply = await askAI(prompt);
    res.json({ reply });
  } catch (err) {
    console.error('Chat error:', err.message);
    const status = err.response?.status || 500;
    const detail = err.response?.data?.error?.message || err.message;
    if (status === 429) {
      return res.status(429).json({ error: 'Rate limit reached. Please wait a moment and try again.' });
    }
    res.status(status).json({ error: 'AI service error', detail });
  }
});

// ─── NUDGE ────────────────────────────────────────────
// POST /ai/nudge
// Body: { daysSinceLastAction: 3 }
router.post('/nudge', auth, async (req, res) => {
  try {
    const { daysSinceLastAction } = req.body;

    const prompt = `You are EcoBot inside EcoQuest, a sustainability tracker app.
The user has not logged any eco-friendly action for ${daysSinceLastAction} day(s).
Write a single short, friendly, motivating nudge message (max 1 sentence) to encourage them to log an action today.
Be warm and upbeat, not guilt-tripping. Use one relevant emoji at the end.`;

    const nudge = await askAI(prompt);
    res.json({ nudge });
  } catch (err) {
    console.error('Nudge error:', err.message);
    const status = err.response?.status || 500;
    const detail = err.response?.data?.error?.message || err.message;
    if (status === 429) {
      return res.status(429).json({ error: 'Rate limit reached. Please wait a moment and try again.' });
    }
    res.status(status).json({ error: 'AI service error', detail });
  }
});

// ─── INSIGHTS ─────────────────────────────────────────
// GET /ai/insights
router.get('/insights', auth, async (req, res) => {
  try {
    const user = await User.findById(req.user.id).select('-password');
    const actions = await Action.find({ userId: req.user.id })
      .sort({ date: -1 })
      .limit(20);

    if (actions.length === 0) {
      return res.json({
        insights: 'Start logging eco actions to get personalized insights! Every action counts. 🌱',
      });
    }

    const actionSummary = actions.reduce((acc, a) => {
      acc[a.actionType] = (acc[a.actionType] || 0) + 1;
      return acc;
    }, {});

    const summaryText = Object.entries(actionSummary)
      .map(([type, count]) => `${type}: ${count} times`)
      .join(', ');

    const prompt = `You are EcoBot inside EcoQuest. Here is a summary of the user's recent eco actions:
${summaryText}
Total points: ${user.points}
Current streak: ${user.streak} days

Give exactly 3 short personalized insights or suggestions to help this user improve their sustainability habits.
Format your response as exactly 3 lines, each starting with an emoji then a space then the insight.
Keep each insight under 15 words. Be specific to their actual data.`;

    const insights = await askAI(prompt);
    res.json({ insights });
  } catch (err) {
    console.error('Insights error:', err.message);
    const status = err.response?.status || 500;
    const detail = err.response?.data?.error?.message || err.message;
    if (status === 429) {
      return res.status(429).json({ error: 'Rate limit reached. Please wait a moment and try again.' });
    }
    res.status(status).json({ error: 'AI service error', detail });
  }
});

module.exports = router;