#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <arm_sve.h>
#include <string.h>
#include <math.h>

#define SIZE   50000000   // 陣列大小
#define REPEAT 100        // 重複次數，取平均

// ---------- Scalar 版本 ----------
void vector_add_scalar(float *a, float *b, float *c, int n) {
    for (int i = 0; i < n; i++) {
        c[i] = a[i] + b[i];
    }
}

// ---------- SVE 版本 ----------
void vector_add_sve(float *a, float *b, float *c, int n) {
    for (int i = 0; i < n; i += svcntw()) {
        svbool_t pg = svwhilelt_b32(i, n);
        svfloat32_t va = svld1(pg, &a[i]);
        svfloat32_t vb = svld1(pg, &b[i]);
        svfloat32_t vc = svadd_f32_m(pg, va, vb);
        svst1(pg, &c[i], vc);
    }
}

// ---------- 計時 ----------
double now_s(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}

// ---------- 檢查正確性 ----------
int check_result(float *ref, float *test, int n) {
    double eps = 1e-6;
    for (int i = 0; i < n; i++) {
        if (fabs(ref[i] - test[i]) > eps) {
            fprintf(stderr, "Mismatch at %d: ref=%f test=%f\n", i, ref[i], test[i]);
            return 0;
        }
    }
    return 1;
}

// ---------- 主程式 ----------
int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s scalar|sve\n", argv[0]);
        return 1;
    }

    // 配置記憶體
    float *a = malloc(SIZE * sizeof(float));
    float *b = malloc(SIZE * sizeof(float));
    float *c = malloc(SIZE * sizeof(float));
    float *ref = malloc(SIZE * sizeof(float));
    if (!a || !b || !c || !ref) {
        fprintf(stderr, "malloc failed\n");
        return 1;
    }

    // 初始化輸入
    for (int i = 0; i < SIZE; i++) {
        a[i] = (float)i;
        b[i] = (float)(i * 2);
    }

    // baseline 結果 (scalar)
    vector_add_scalar(a, b, ref, SIZE);

    const char *mode = argv[1];
    double total = 0;

    for (int r = 0; r < REPEAT; r++) {
        double start = now_s();

        if (strcmp(mode, "scalar") == 0) {
            vector_add_scalar(a, b, c, SIZE);
        } else if (strcmp(mode, "sve") == 0) {
            vector_add_sve(a, b, c, SIZE);
        } else {
            fprintf(stderr, "Unknown mode: %s\n", mode);
            return 1;
        }

        double end = now_s();
        total += (end - start);
    }

    double avg_time = total / REPEAT;
    printf("Mode=%s,total_time=%.6f sec, avg_time=%.6f sec, size=%d, repeat=%d\n",
           mode, total, avg_time, SIZE, REPEAT);

    // correctness check
    int ok = check_result(ref, c, SIZE);
    printf("Correctness: %s\n", ok ? "OK" : "Mismatch!");

    free(a); free(b); free(c); free(ref);
    return 0;
}

