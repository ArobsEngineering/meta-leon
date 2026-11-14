// SPDX-License-Identifier: MIT
/*
 * gdbtest.c - deterministic program for a GDB / gdbserver sanity session.
 *
 * A worker thread calls level1() -> ... -> level5() twice; level5() calls
 * compute(). All values depend only on the iteration number, so a session
 * on any host or target shows the same frames, lines and variables.
 */
#include <stdio.h>
#include <string.h>
#include <pthread.h>

struct point {
    int x;
    int y;
    double weight;
};

static int compute(int a, int b)
{
    int sum = a + b;
    int product = a * b;
    int value = sum * 10 + product;
    return value;
}

static int level5(int depth, struct point *p)
{
    int local5 = depth * 5;
    int result = compute(local5, p->x);
    result += p->y;
    return result;
}

static int level4(int depth, struct point *p)
{
    int local4 = depth * 4;
    p->y += local4;
    return level5(depth + 1, p) + local4;
}

static int level3(int depth, struct point *p)
{
    int local3 = depth * 3;
    double ratio = local3 / 2.0 + p->weight;
    char tag[8] = { 0 };
    snprintf(tag, sizeof(tag), "L3-%d", depth);
    return level4(depth + 1, p) + (int)ratio + (int)strlen(tag);
}

static int level2(int depth, struct point *p)
{
    int local2 = depth * 2;
    p->x += local2;
    return level3(depth + 1, p) + local2;
}

static int level1(int depth, struct point *p)
{
    int local1 = depth + 1;
    return level2(depth + 1, p) + local1;
}

static void *worker(void *arg)
{
    int iterations = *(int *)arg;
    int total = 0;

    for (int iter = 0; iter < iterations; iter++) {
        struct point p = { iter + 1, 100 + iter, 0.5 * (iter + 1) };
        total += level1(iter, &p);
    }
    printf("worker total = %d\n", total);
    return NULL;
}

int main(void)
{
    pthread_t thread;
    int iterations = 2;

    if (pthread_create(&thread, NULL, worker, &iterations) != 0) {
        perror("pthread_create");
        return 1;
    }
    pthread_join(thread, NULL);
    printf("done\n");
    return 0;
}
