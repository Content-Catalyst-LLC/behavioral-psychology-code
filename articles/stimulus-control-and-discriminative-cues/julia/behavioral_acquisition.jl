# Toy behavioral acquisition and extinction update model.
# Educational only.

behavior_strength = 0.25
reinforcement = 0.70
punishment_pressure = 0.10
learning_rate = 0.12
suppression_rate = 0.08

for t in 1:40
    behavior_strength = behavior_strength +
        learning_rate * reinforcement * (1.0 - behavior_strength) -
        suppression_rate * punishment_pressure * behavior_strength

    behavior_strength = clamp(behavior_strength, 0.0, 1.0)
    println("Session ", t, ": behavior strength = ", round(behavior_strength, digits=3))
end
