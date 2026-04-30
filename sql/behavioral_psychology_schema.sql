-- Root schema for behavioral psychology, reinforcement,
-- extinction, stimulus control, and behavior-change data.
-- Educational only. Not a clinical, diagnostic, or therapeutic tool.

CREATE TABLE IF NOT EXISTS participants (
    participant_id TEXT PRIMARY KEY,
    context_label TEXT,
    age_band TEXT,
    notes TEXT
);

CREATE TABLE IF NOT EXISTS target_behaviors (
    behavior_id TEXT PRIMARY KEY,
    participant_id TEXT,
    behavior_label TEXT NOT NULL,
    operational_definition TEXT,
    measurement_unit TEXT,
    ethical_notes TEXT
);

CREATE TABLE IF NOT EXISTS behavior_observations (
    observation_id INTEGER PRIMARY KEY,
    participant_id TEXT NOT NULL,
    behavior_id TEXT NOT NULL,
    session_index INTEGER NOT NULL,
    schedule_type TEXT,
    antecedent_label TEXT,
    reinforcement_density REAL,
    punishment_pressure REAL,
    habit_strength REAL,
    response_rate REAL,
    response_duration REAL,
    latency_seconds REAL,
    extinction_phase INTEGER,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS intervention_events (
    event_id INTEGER PRIMARY KEY,
    participant_id TEXT NOT NULL,
    behavior_id TEXT NOT NULL,
    session_index INTEGER NOT NULL,
    intervention_type TEXT,
    prompt_level TEXT,
    consequence_type TEXT,
    consent_confirmed INTEGER,
    dignity_notes TEXT,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
