#include <stdio.h>

// Toy behavior-change score.
// Educational only.
// Compile with: cc c/behavior_change_score.c -o outputs/behavior_change_score

double behavior_change_score(double antecedent, double consequence, double motivation, double stimulus_control, double support, double habit) {
    return 0.18 * antecedent + 0.24 * consequence + 0.16 * motivation + 0.16 * stimulus_control + 0.16 * support - 0.18 * habit;
}

int main(void) {
    double score = behavior_change_score(0.70, 0.85, 0.60, 0.65, 0.75, 0.40);
    printf("Behavior-change score: %.3f\n", score);
    return 0;
}
