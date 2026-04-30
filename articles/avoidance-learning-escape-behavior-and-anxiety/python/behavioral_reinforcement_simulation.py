"""Synthetic behavioral psychology reinforcement simulation.

This script creates toy reinforcement-schedule and extinction data for article examples.
It is educational only and not a clinical, diagnostic, therapeutic,
educational-placement, or behavior-assessment tool.
"""

from pathlib import Path
import csv
import random

random.seed(5151)

n_agents = 220
n_sessions = 60
schedules = ["continuous", "fixed_ratio", "variable_ratio", "extinction"]

records = []
observation_id = 1

def reinforcement_probability(schedule: str) -> float:
    if schedule == "continuous":
        return 0.90
    if schedule == "fixed_ratio":
        return 0.55
    if schedule == "variable_ratio":
        return random.uniform(0.25, 0.75)
    if schedule == "extinction":
        return 0.00
    return 0.00

for agent_id in range(1, n_agents + 1):
    participant_id = f"P{agent_id:03d}"
    behavior_id = f"B{agent_id:03d}"
    schedule = random.choice(schedules)

    behavior_strength = random.uniform(0.10, 0.45)
    habit_strength = random.uniform(0.05, 0.35)

    for session in range(1, n_sessions + 1):
        reinforcement = reinforcement_probability(schedule)

        learning_gain = 0.12 * reinforcement * (1.0 - behavior_strength)
        extinction_loss = 0.06 * (1.0 - reinforcement) * behavior_strength

        if schedule == "variable_ratio":
            extinction_loss *= 0.60

        behavior_strength = behavior_strength + learning_gain - extinction_loss
        behavior_strength = max(0.0, min(1.0, behavior_strength))

        habit_strength = habit_strength + 0.03 * behavior_strength - 0.01 * (1.0 - reinforcement)
        habit_strength = max(0.0, min(1.0, habit_strength))

        response_rate = max(
            0.0,
            5.0 + 25.0 * behavior_strength + 8.0 * habit_strength + random.gauss(0.0, 2.0)
        )

        records.append({
            "observation_id": observation_id,
            "participant_id": participant_id,
            "behavior_id": behavior_id,
            "session": session,
            "schedule": schedule,
            "reinforcement_probability": round(reinforcement, 3),
            "behavior_strength": round(behavior_strength, 3),
            "habit_strength": round(habit_strength, 3),
            "response_rate": round(response_rate, 3),
            "extinction_phase": int(schedule == "extinction"),
        })

        observation_id += 1

processed = Path(__file__).resolve().parents[1] / "data" / "processed"
processed.mkdir(parents=True, exist_ok=True)

observations_path = processed / "synthetic_behavioral_observations.csv"

with observations_path.open("w", newline="", encoding="utf-8") as handle:
    writer = csv.DictWriter(handle, fieldnames=records[0].keys())
    writer.writeheader()
    writer.writerows(records)

print(f"Wrote {len(records)} behavioral observations to {observations_path}")
