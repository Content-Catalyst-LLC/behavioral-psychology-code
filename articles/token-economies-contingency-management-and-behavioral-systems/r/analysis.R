# Synthetic behavioral psychology analysis.
# Run after the Python script creates data/processed/synthetic_behavioral_observations.csv.
# Educational only. Not clinical or diagnostic.

# install.packages(c("tidyverse", "broom"))
library(tidyverse)
library(broom)

data_path <- file.path("data", "processed", "synthetic_behavioral_observations.csv")

if (!file.exists(data_path)) {
  stop("Run: python3 python/behavioral_reinforcement_simulation.py")
}

behavior_data <- read.csv(data_path)

summary_table <- behavior_data %>%
  group_by(schedule, session) %>%
  summarize(
    mean_reinforcement = mean(reinforcement_probability),
    mean_behavior_strength = mean(behavior_strength),
    mean_habit_strength = mean(habit_strength),
    mean_response_rate = mean(response_rate),
    .groups = "drop"
  )

dir.create("outputs", showWarnings = FALSE, recursive = TRUE)
write.csv(summary_table, file.path("outputs", "behavioral_schedule_summary.csv"), row.names = FALSE)

rate_model <- lm(
  response_rate ~ schedule + session + reinforcement_probability + habit_strength,
  data = behavior_data
)

print(summary(rate_model))
print(tidy(rate_model, conf.int = TRUE))
print(head(summary_table))
