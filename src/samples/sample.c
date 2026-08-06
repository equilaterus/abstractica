#include <stdio.h>
#include <stdlib.h>

#define MAX_RETRIES 3

typedef struct {
    char *name;
    unsigned int attempts;
    double score;
} Task;

static int calculate_score(const Task *task, int bonus) {
    return (int)task->score + bonus;
}

int main(void) {
    Task task = {
        .name       = "Compile theme",
        .attempts   = 1,
        .score      = 98.5
    };
    int result = calculate_score(&task, MAX_RETRIES);

    // Built-in function and constant preview.
    printf("%s: %d\n", task.name, result);
    return EXIT_SUCCESS;
}
