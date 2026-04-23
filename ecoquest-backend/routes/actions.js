const router = require('express').Router();
const auth = require('../middleware/auth');
const Action = require('../models/Action');
const User = require('../models/User');

const ACTION_POINTS = {
  cycling: 30,
  recycling: 20,
  planting: 50,
  power_saving: 15,
  veg_meal: 25,
  short_shower: 10,
};

// ─── BADGE CHECKER ────────────────────────────────────
function getBadgesForPoints(points) {
  const badges = [];
  if (points >= 50)   badges.push('First Step 🌱');
  if (points >= 100)  badges.push('Eco Beginner 🌿');
  if (points >= 250)  badges.push('Green Warrior ⚔️');
  if (points >= 500)  badges.push('Earth Guardian 🛡️');
  if (points >= 1000) badges.push('Planet Hero 🌍');
  return badges;
}

// ─── STREAK CHECKER ───────────────────────────────────
function calculateStreak(lastActionDate, currentStreak) {
  if (!lastActionDate) return 1; // first ever action

  const now = new Date();
  const last = new Date(lastActionDate);

  // Strip time, compare only dates
  const today = new Date(now.getFullYear(), now.getMonth(), now.getDate());
  const lastDay = new Date(last.getFullYear(), last.getMonth(), last.getDate());

  const diffMs = today - lastDay;
  const diffDays = Math.floor(diffMs / (1000 * 60 * 60 * 24));

  if (diffDays === 0) return currentStreak;      // same day, no change
  if (diffDays === 1) return currentStreak + 1;  // next day, streak continues
  return 1;                                       // missed a day, reset
}

// ─── LOG AN ACTION ────────────────────────────────────
router.post('/action', auth, async (req, res) => {
  try {
    const { actionType } = req.body;

    if (!actionType) {
      return res.status(400).json({ error: 'actionType is required' });
    }

    const points = ACTION_POINTS[actionType] || 10;

    // Get current user
    const user = await User.findById(req.user.id);

    // Calculate new streak
    const newStreak = calculateStreak(user.lastActionDate, user.streak);

    // Calculate new points total
    const newPoints = user.points + points;

    // Calculate badges earned so far
    const newBadges = getBadgesForPoints(newPoints);

    // Find newly unlocked badges (ones not in user.badges already)
    const newlyUnlocked = newBadges.filter(b => !user.badges.includes(b));

    // Save the action
    await Action.create({
      userId: req.user.id,
      actionType,
      points,
    });

    // Update user
    const updatedUser = await User.findByIdAndUpdate(
      req.user.id,
      {
        $inc: { points: points },
        $set: {
          streak: newStreak,
          lastActionDate: new Date(),
          badges: newBadges,
        },
      },
      { new: true }
    );

    res.json({
      message: 'Action logged!',
      pointsEarned: points,
      totalPoints: updatedUser.points,
      streak: updatedUser.streak,
      badges: updatedUser.badges,
      newlyUnlocked: newlyUnlocked, // tells Flutter to celebrate
    });
  } catch (err) {
    console.error('Action error:', err.message);
    res.status(500).json({ error: 'Server error' });
  }
});

// ─── DASHBOARD ────────────────────────────────────────
router.get('/dashboard', auth, async (req, res) => {
  try {
    const user = await User.findById(req.user.id).select('-password');
    const totalActions = await Action.countDocuments({ userId: req.user.id });
    const recentActions = await Action.find({ userId: req.user.id })
      .sort({ date: -1 })
      .limit(5);

    // Days since last action (for nudge)
    let daysSinceLastAction = 0;
    if (user.lastActionDate) {
      const now = new Date();
      const last = new Date(user.lastActionDate);
      const diffMs = now - last;
      daysSinceLastAction = Math.floor(diffMs / (1000 * 60 * 60 * 24));
    }

    res.json({
      name: user.name,
      email: user.email,
      points: user.points,
      streak: user.streak,
      badges: user.badges,
      totalActions,
      recentActions,
      daysSinceLastAction,
    });
  } catch (err) {
    console.error('Dashboard error:', err.message);
    res.status(500).json({ error: 'Server error' });
  }
});

module.exports = router;