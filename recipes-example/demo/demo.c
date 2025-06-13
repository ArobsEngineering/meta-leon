// MIT License

// Copyright (c) 2025 Arobs Engineering

// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:

// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.

// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>
#include <pthread.h>

#include <lttng/tracef.h>

#define N 500  // Matrix size

typedef struct
{
    int thread_num;
    volatile float A[N][N], B[N][N], C[N][N];
} demo_t;

void matrix_multiply(int n, float A[][N], float B[][N], float C[][N]) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            C[i][j] = 0;
            for (int k = 0; k < n; k++) {
                C[i][j] += A[i][k] * B[k][j];
            }
        }
    }
}

void initialize_matrix(int n, float matrix[][N]) {
    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            matrix[i][j] = rand() % 100;
        }
    }
}

void* thread_function(void* arg) {
    demo_t *parg = (demo_t*) arg;

    printf("Hello from thread %d\n", parg->thread_num);
    tracef("Hello from thread %d\n", parg->thread_num);
    
    // Seed random number generator
    srand(time(NULL));
    
    // Initialize matrices
    initialize_matrix(N, parg->A);
    initialize_matrix(N, parg->B);

    printf("Starting matrix multiplication...\n");

    // Perform matrix multiplication
    matrix_multiply(N, parg->A, parg->B, parg->C);

    printf("Matrix multiplication completed.\n");

    free(arg);  // Free the dynamically allocated argument
    return NULL;
}

int main(int argc, char* argv[]) {
    int num_threads = 5;

    tracef("Hello from user-space!");

    if (argc == 2) {
        int arg = atoi(argv[1]);
        if (arg >= 0) {
            num_threads = arg;
        }
    }

    pthread_t* threads = malloc(sizeof(pthread_t) * num_threads);
    if (!threads) {
        perror("malloc");
        return EXIT_FAILURE;
    }

    for (int i = 0; i < num_threads; ++i) {
        demo_t *data = malloc(sizeof(demo_t));
        if (!data) {
            perror("malloc");
            return EXIT_FAILURE;
        }
        data->thread_num = i;
        if (pthread_create(&threads[i], NULL, thread_function, data) != 0) {
            perror("pthread_create");
            return EXIT_FAILURE;
        }
    }

    for (int i = 0; i < num_threads; ++i) {
        pthread_join(threads[i], NULL);
    }

    free(threads);

    return EXIT_SUCCESS;
}

