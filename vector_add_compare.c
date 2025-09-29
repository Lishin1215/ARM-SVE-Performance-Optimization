#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <arm_sve.h> // SVE 支援的標頭檔

#define SIZE 50000000 // 測試陣列的大小
#define REPEAT 1000

// 普通版本的向量加法
void vector_add(float *a, float *b, float *c) {
    for (int i = 0; i < SIZE; i++) {
        c[i] = a[i] + b[i];
    }
}

// 使用 SVE 的向量加法
void vector_add_sve(float *a, float *b, float *c) {
    for (int i = 0; i < SIZE; i += svcntw()) {
        svbool_t pg = svwhilelt_b32(i, SIZE); // 適用於剩餘元素的 mask
        svfloat32_t va = svld1(pg, &a[i]);    // 加載向量 a
        svfloat32_t vb = svld1(pg, &b[i]);    // 加載向量 b
        svfloat32_t vc = svadd_f32_m(pg, va, vb); // 向量相加
        svst1(pg, &c[i], vc); // 儲存計算結果
    }
}

// 計時工具函數
double get_time_in_seconds() {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec / 1e9;
}

int main() {
    // 動態分配記憶體，避免大陣列超出堆疊空間
    float *a = (float *)malloc(SIZE * sizeof(float));
    float *b = (float *)malloc(SIZE * sizeof(float));
    float *c = (float *)malloc(SIZE * sizeof(float));
    float *d = (float *)malloc(SIZE * sizeof(float));

    // 初始化陣列
    for (int i = 0; i < SIZE; i++) {
        a[i] = (float)i;
        b[i] = (float)(i * 2);
    }

    // 計時普通版本
    double start = get_time_in_seconds();
    for (int r = 0; r < REPEAT; ++r)
        vector_add(a, b, c);
    double end = get_time_in_seconds();
    printf("Time taken by regular vector_add: %f seconds\n", end - start);

    // 計時 SVE 版本
    start = get_time_in_seconds();
    for (int r = 0; r < REPEAT; ++r)
        vector_add_sve(a, b, d);
    end = get_time_in_seconds();
    printf("Time taken by vector_add_sve: %f seconds\n", end - start);

    int same = 1;
    for (int i = 0; i < SIZE; i++) {
        if (c[i] != d[i]) {
            printf("Mismatch at index %d: %f != %f\n", i, c[i], d[i]);
            same = 0;
            break;
        }
    }
    if (same) {
        printf("Results match!\n");
    }

    // 釋放記憶體
    free(a);
    free(b);
    free(c);
    free(d);

    return 0;
}
