-- Article-level synthetic behavioral psychology schema.
-- Educational only. Not clinical, diagnostic, or therapeutic.

CREATE TABLE IF NOT EXISTS behavior_observations (
    observation_id INTEGER PRIMARY KEY,
    participant_id TEXT NOT NULL,
    behavior_id TEXT NOT NULL,
    session INTEGER NOT NULL,
    schedule TEXT,
    reinforcement_probability REAL,
    behavior_strength REAL,
    habit_strength REAL,
    response_rate REAL,
    extinction_phase INTEGER
);

CREATE TABLE IF NOT EXISTS intervention_events (
    event_id INTEGER PRIMARY KEY,
    participant_id TEXT NOT NULL,
    behavior_id TEXT NOT NULL,
    session INTEGER NOT NULL,
    intervention_type TEXT,
    antecedent_label TEXT,
    consequence_type TEXT,
    consent_confirmed INTEGER,
    dignity_notes TEXT
);

CREATE INDEX IF NOT EXISTS idx_behavior_obs_participant
ON behavior_observations(participant_id);

CREATE INDEX IF NOT EXISTS idx_behavior_obs_behavior
ON behavior_observations(behavior_id);

CREATE INDEX IF NOT EXISTS idx_behavior_obs_session
ON behavior_observations(session);

CREATE INDEX IF NOT EXISTS idx_behavior_obs_schedule
ON behavior_observations(schedule);
