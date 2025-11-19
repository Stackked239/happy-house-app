-- Notifications and Gamification Features Migration
-- Adds notification preferences, achievements, and user achievements tables

-- Notification Preferences Table
CREATE TABLE notification_preferences (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES family_members(id) ON DELETE CASCADE,
  enabled BOOLEAN NOT NULL DEFAULT TRUE,
  reminder_time INTEGER NOT NULL DEFAULT 60, -- minutes before task
  daily_summary BOOLEAN NOT NULL DEFAULT TRUE,
  low_stock BOOLEAN NOT NULL DEFAULT TRUE,
  achievement_unlocks BOOLEAN NOT NULL DEFAULT TRUE,
  browser_notifications BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(user_id)
);

-- Achievements Table
CREATE TABLE achievements (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL UNIQUE,
  display_name TEXT NOT NULL,
  description TEXT NOT NULL,
  icon TEXT NOT NULL,
  category TEXT NOT NULL CHECK (category IN ('Tasks', 'Streak', 'Speed', 'Quality', 'Inventory', 'Special')),
  points INTEGER NOT NULL DEFAULT 0,
  tier TEXT NOT NULL CHECK (tier IN ('Bronze', 'Silver', 'Gold', 'Platinum')) DEFAULT 'Bronze',
  unlock_criteria JSONB NOT NULL, -- {type: 'task_count', value: 5}
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- User Achievements (unlocked badges)
CREATE TABLE user_achievements (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES family_members(id) ON DELETE CASCADE,
  achievement_id UUID NOT NULL REFERENCES achievements(id) ON DELETE CASCADE,
  unlocked_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  progress INTEGER DEFAULT 0,
  UNIQUE(user_id, achievement_id)
);

-- Notifications Table (for in-app notification center)
CREATE TABLE notifications (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES family_members(id) ON DELETE CASCADE,
  type TEXT NOT NULL CHECK (type IN ('task_reminder', 'task_overdue', 'achievement', 'low_stock', 'daily_summary')),
  title TEXT NOT NULL,
  message TEXT NOT NULL,
  data JSONB, -- Additional data like task_id, achievement_id, etc.
  read BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Indexes for performance
CREATE INDEX idx_notification_preferences_user_id ON notification_preferences(user_id);
CREATE INDEX idx_user_achievements_user_id ON user_achievements(user_id);
CREATE INDEX idx_user_achievements_achievement_id ON user_achievements(achievement_id);
CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_created_at ON notifications(created_at);
CREATE INDEX idx_notifications_read ON notifications(read);

-- Updated_at trigger for notification_preferences
CREATE TRIGGER update_notification_preferences_updated_at
  BEFORE UPDATE ON notification_preferences
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- Row Level Security
ALTER TABLE notification_preferences ENABLE ROW LEVEL SECURITY;
ALTER TABLE achievements ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_achievements ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;

-- Allow all operations (no auth required for single-household use)
CREATE POLICY "Allow all operations on notification_preferences" ON notification_preferences FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations on achievements" ON achievements FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations on user_achievements" ON user_achievements FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations on notifications" ON notifications FOR ALL USING (true) WITH CHECK (true);

-- Insert default achievements
INSERT INTO achievements (name, display_name, description, icon, category, points, tier, unlock_criteria) VALUES
  ('first_task', 'First Steps', 'Complete your first task', '🎯', 'Tasks', 10, 'Bronze', '{"type": "task_count", "value": 1}'),
  ('task_5', 'Getting Started', 'Complete 5 tasks', '⭐', 'Tasks', 25, 'Bronze', '{"type": "task_count", "value": 5}'),
  ('task_25', 'Task Warrior', 'Complete 25 tasks', '💪', 'Tasks', 50, 'Silver', '{"type": "task_count", "value": 25}'),
  ('task_50', 'Cleaning Expert', 'Complete 50 tasks', '🏆', 'Tasks', 100, 'Gold', '{"type": "task_count", "value": 50}'),
  ('task_100', 'Master Cleaner', 'Complete 100 tasks', '👑', 'Tasks', 250, 'Platinum', '{"type": "task_count", "value": 100}'),

  ('daily_5', 'Productive Day', 'Complete 5 tasks in one day', '🔥', 'Tasks', 30, 'Silver', '{"type": "daily_task_count", "value": 5}'),
  ('daily_10', 'Super Productive', 'Complete 10 tasks in one day', '⚡', 'Tasks', 75, 'Gold', '{"type": "daily_task_count", "value": 10}'),

  ('streak_3', 'Building Habits', 'Maintain a 3-day streak', '📅', 'Streak', 20, 'Bronze', '{"type": "streak", "value": 3}'),
  ('streak_7', 'Week Warrior', 'Maintain a 7-day streak', '🔥', 'Streak', 50, 'Silver', '{"type": "streak", "value": 7}'),
  ('streak_14', 'Two Week Champion', 'Maintain a 14-day streak', '💎', 'Streak', 100, 'Gold', '{"type": "streak", "value": 14}'),
  ('streak_30', 'Monthly Master', 'Maintain a 30-day streak', '🌟', 'Streak', 200, 'Platinum', '{"type": "streak", "value": 30}'),

  ('speed_demon', 'Speed Demon', 'Complete 3 tasks faster than estimated', '⚡', 'Speed', 40, 'Silver', '{"type": "fast_completion", "value": 3}'),
  ('lightning_fast', 'Lightning Fast', 'Complete 10 tasks faster than estimated', '🚀', 'Speed', 100, 'Gold', '{"type": "fast_completion", "value": 10}'),

  ('perfect_week', 'Perfect Week', 'Complete all tasks for 7 days straight', '✨', 'Quality', 150, 'Platinum', '{"type": "perfect_week", "value": 7}'),
  ('on_time_10', 'Punctual Pro', 'Complete 10 tasks on time', '⏰', 'Quality', 50, 'Silver', '{"type": "on_time", "value": 10}'),

  ('deep_clean_5', 'Deep Clean Master', 'Complete 5 deep clean tasks', '🧹', 'Tasks', 40, 'Silver', '{"type": "task_type", "task_type": "Deep Clean", "value": 5}'),
  ('organizer', 'Organization Guru', 'Complete 5 organize tasks', '📦', 'Tasks', 40, 'Silver', '{"type": "task_type", "task_type": "Organize", "value": 5}'),

  ('inventory_keeper', 'Inventory Keeper', 'Add 10 supplies to inventory', '📋', 'Inventory', 30, 'Bronze', '{"type": "inventory_add", "value": 10}'),
  ('supply_master', 'Supply Master', 'Never let supplies run low for 30 days', '🎒', 'Inventory', 100, 'Gold', '{"type": "inventory_vigilance", "value": 30}'),

  ('early_bird', 'Early Bird', 'Complete a task before 8 AM', '🌅', 'Special', 25, 'Bronze', '{"type": "early_completion", "hour": 8}'),
  ('night_owl', 'Night Owl', 'Complete a task after 10 PM', '🌙', 'Special', 25, 'Bronze', '{"type": "late_completion", "hour": 22}'),
  ('weekend_warrior', 'Weekend Warrior', 'Complete 5 tasks on a weekend', '🎯', 'Special', 50, 'Silver', '{"type": "weekend_tasks", "value": 5}');

-- Function to check and award achievements
CREATE OR REPLACE FUNCTION check_and_award_achievement(
  p_user_id UUID,
  p_achievement_name TEXT
)
RETURNS BOOLEAN AS $$
DECLARE
  v_achievement_id UUID;
  v_already_unlocked BOOLEAN;
BEGIN
  -- Get achievement ID
  SELECT id INTO v_achievement_id
  FROM achievements
  WHERE name = p_achievement_name;

  IF v_achievement_id IS NULL THEN
    RETURN FALSE;
  END IF;

  -- Check if already unlocked
  SELECT EXISTS(
    SELECT 1 FROM user_achievements
    WHERE user_id = p_user_id AND achievement_id = v_achievement_id
  ) INTO v_already_unlocked;

  IF v_already_unlocked THEN
    RETURN FALSE;
  END IF;

  -- Award achievement
  INSERT INTO user_achievements (user_id, achievement_id)
  VALUES (p_user_id, v_achievement_id);

  -- Award points
  UPDATE family_members
  SET points = points + (SELECT points FROM achievements WHERE id = v_achievement_id)
  WHERE id = p_user_id;

  RETURN TRUE;
END;
$$ LANGUAGE plpgsql;

-- Function to get user's achievement progress
CREATE OR REPLACE FUNCTION get_achievement_progress(p_user_id UUID)
RETURNS TABLE(
  achievement_id UUID,
  achievement_name TEXT,
  display_name TEXT,
  description TEXT,
  icon TEXT,
  category TEXT,
  points INTEGER,
  tier TEXT,
  unlocked BOOLEAN,
  unlocked_at TIMESTAMPTZ,
  current_progress INTEGER,
  target_value INTEGER
) AS $$
BEGIN
  RETURN QUERY
  SELECT
    a.id,
    a.name,
    a.display_name,
    a.description,
    a.icon,
    a.category,
    a.points,
    a.tier,
    ua.id IS NOT NULL as unlocked,
    ua.unlocked_at,
    COALESCE(ua.progress, 0) as current_progress,
    CAST(a.unlock_criteria->>'value' AS INTEGER) as target_value
  FROM achievements a
  LEFT JOIN user_achievements ua ON a.id = ua.achievement_id AND ua.user_id = p_user_id
  ORDER BY a.tier, a.category, a.points;
END;
$$ LANGUAGE plpgsql;
