fn behavior_change_score(
    antecedent: f64,
    consequence: f64,
    motivation: f64,
    stimulus_control: f64,
    support: f64,
    habit: f64,
) -> f64 {
    0.18 * antecedent + 0.24 * consequence + 0.16 * motivation +
    0.16 * stimulus_control + 0.16 * support - 0.18 * habit
}

fn main() {
    let score = behavior_change_score(0.70, 0.85, 0.60, 0.65, 0.75, 0.40);
    println!("Behavior-change score: {:.3}", score);
}
