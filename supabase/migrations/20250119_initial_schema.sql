-- Happy House Cleaning Scheduler Database Schema
-- This migration creates all tables, indexes, and RLS policies

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Family Members Table
CREATE TABLE family_members (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  avatar_url TEXT,
  color TEXT NOT NULL DEFAULT '#1976d2',
  age_category TEXT NOT NULL CHECK (age_category IN ('Adult', 'Teen', 'Child')),
  notification_sound TEXT NOT NULL DEFAULT 'default',
  points INTEGER NOT NULL DEFAULT 0,
  streak INTEGER NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Supplies Table
CREATE TABLE supplies (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  quantity INTEGER NOT NULL DEFAULT 0,
  min_quantity INTEGER NOT NULL DEFAULT 0,
  cost DECIMAL(10, 2),
  purchase_link TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Tasks Table
CREATE TABLE tasks (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title TEXT NOT NULL,
  room TEXT NOT NULL,
  task_type TEXT NOT NULL,
  assigned_to UUID NOT NULL REFERENCES family_members(id) ON DELETE CASCADE,
  priority TEXT NOT NULL CHECK (priority IN ('High', 'Medium', 'Low')),
  estimated_duration INTEGER NOT NULL, -- in minutes
  notes TEXT,
  recurrence_rule TEXT, -- RRule format (RFC 5545)
  start_date TIMESTAMPTZ NOT NULL,
  end_date TIMESTAMPTZ,
  skip_dates TEXT[] DEFAULT '{}', -- Array of ISO date strings to skip
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Task Supplies Junction Table
CREATE TABLE task_supplies (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  supply_id UUID NOT NULL REFERENCES supplies(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE(task_id, supply_id)
);

-- Task Completions Table
CREATE TABLE task_completions (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  task_id UUID NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  completed_by UUID NOT NULL REFERENCES family_members(id) ON DELETE CASCADE,
  completed_at TIMESTAMPTZ NOT NULL,
  time_taken INTEGER, -- in minutes
  on_time BOOLEAN NOT NULL DEFAULT TRUE,
  notes TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Indexes for performance
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_tasks_start_date ON tasks(start_date);
CREATE INDEX idx_tasks_room ON tasks(room);
CREATE INDEX idx_task_completions_task_id ON task_completions(task_id);
CREATE INDEX idx_task_completions_completed_by ON task_completions(completed_by);
CREATE INDEX idx_task_completions_completed_at ON task_completions(completed_at);
CREATE INDEX idx_task_supplies_task_id ON task_supplies(task_id);
CREATE INDEX idx_task_supplies_supply_id ON task_supplies(supply_id);

-- Updated_at trigger function
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply updated_at triggers
CREATE TRIGGER update_family_members_updated_at
  BEFORE UPDATE ON family_members
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tasks_updated_at
  BEFORE UPDATE ON tasks
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_supplies_updated_at
  BEFORE UPDATE ON supplies
  FOR EACH ROW
  EXECUTE FUNCTION update_updated_at_column();

-- Row Level Security (RLS)
-- Since this is a single-household app with no auth, we'll enable RLS but allow all operations
-- This provides a security foundation if auth is added later

ALTER TABLE family_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE task_supplies ENABLE ROW LEVEL SECURITY;
ALTER TABLE task_completions ENABLE ROW LEVEL SECURITY;
ALTER TABLE supplies ENABLE ROW LEVEL SECURITY;

-- Allow all operations (no auth required for single-household use)
CREATE POLICY "Allow all operations on family_members" ON family_members FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations on tasks" ON tasks FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations on task_supplies" ON task_supplies FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations on task_completions" ON task_completions FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Allow all operations on supplies" ON supplies FOR ALL USING (true) WITH CHECK (true);

-- Helpful views for common queries
CREATE VIEW task_details AS
SELECT
  t.*,
  fm.name as assigned_to_name,
  fm.color as assigned_to_color,
  json_agg(
    json_build_object(
      'id', s.id,
      'name', s.name,
      'category', s.category,
      'quantity', s.quantity
    )
  ) FILTER (WHERE s.id IS NOT NULL) as supplies
FROM tasks t
LEFT JOIN family_members fm ON t.assigned_to = fm.id
LEFT JOIN task_supplies ts ON t.id = ts.task_id
LEFT JOIN supplies s ON ts.supply_id = s.id
GROUP BY t.id, fm.name, fm.color;

-- Function to check low inventory supplies
CREATE OR REPLACE FUNCTION get_low_inventory_supplies()
RETURNS TABLE(id UUID, name TEXT, category TEXT, quantity INTEGER, min_quantity INTEGER) AS $$
BEGIN
  RETURN QUERY
  SELECT s.id, s.name, s.category, s.quantity, s.min_quantity
  FROM supplies s
  WHERE s.quantity <= s.min_quantity;
END;
$$ LANGUAGE plpgsql;
