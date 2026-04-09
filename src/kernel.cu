#include "kernel.h"
#include <cuda_runtime.h>

__global__ void grayscale_kernel(unsigned char* input, unsigned char* output, int w, int h) {
    int x = blockIdx.x * blockDim.x + threadIdx.x;
    int y = blockIdx.y * blockDim.y + threadIdx.y;

    if (x >= w || y >= h) return;

    int idx = (y * w + x) * 3;

    unsigned char r = input[idx];
    unsigned char g = input[idx + 1];
    unsigned char b = input[idx + 2];

    // intuitive grayscale formula
    unsigned char gray = 0.299f * r + 0.587f * g + 0.114f * b;

    output[idx] = gray;
    output[idx + 1] = gray;
    output[idx + 2] = gray;
}

void run_grayscale(unsigned char* input, unsigned char* output, int w, int h) {
    unsigned char *d_in, *d_out;
    size_t size = w * h * 3;

    cudaMalloc(&d_in, size);
    cudaMalloc(&d_out, size);

    cudaMemcpy(d_in, input, size, cudaMemcpyHostToDevice);

    dim3 block(16, 16);
    dim3 grid((w + 15)/16, (h + 15)/16);

    grayscale_kernel<<<grid, block>>>(d_in, d_out, w, h);

    cudaMemcpy(output, d_out, size, cudaMemcpyDeviceToHost);

    cudaFree(d_in);
    cudaFree(d_out);
}