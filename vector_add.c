#include <stdio.h>
#define SIZE 8

void vector_add(float *a, float *b, float *c) {
    for (int i = 0; i < SIZE; i++) {
        c[i] = a[i] + b[i];
    }
}

int main() {
    float a[SIZE] = {1, 2, 3, 4, 5, 6, 7, 8};
    float b[SIZE] = {10, 20, 30, 40, 50, 60, 70, 80};
    float c[SIZE];

    vector_add(a, b, c);

    for (int i = 0; i < SIZE; i++) {
        printf("%f ", c[i]);
    }

    return 0;
}
