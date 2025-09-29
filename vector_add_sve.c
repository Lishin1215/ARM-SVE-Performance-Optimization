#include <arm_sve.h>
#include <stdio.h>

void vector_add_sve(float *a, float *b, float *c, int size) {
    for (int i = 0; i < size; i += svcntw()) {
        svbool_t pg = svwhilelt_b32(i, size);
        svfloat32_t va = svld1(pg, &a[i]);
        svfloat32_t vb = svld1(pg, &b[i]);
        svfloat32_t vc = svadd_f32_m(pg, va, vb);
        svst1(pg, &c[i], vc);
    }
}

int main() {
    int size = 8;
    float a[8] = {1, 2, 3, 4, 5, 6, 7, 8};
    float b[8] = {10, 20, 30, 40, 50, 60, 70, 80};
    float c[8];

    vector_add_sve(a, b, c, size);

    for (int i = 0; i < size; i++) {
        printf("%f ", c[i]);
    }

    return 0;
}
