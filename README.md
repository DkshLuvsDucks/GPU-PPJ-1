# GPU Image Processing using CUDA (Blur + Inversion)

## 📌 Overview

This project implements a GPU-accelerated image processing pipeline using CUDA.
The program processes a large dataset of images by applying two operations:

1. **Blur (3×3 averaging filter)**
2. **Color inversion**

These operations are executed on the GPU using a custom CUDA kernel, demonstrating parallel image processing.

---

## 🚀 Features

* Processes **100+ images in batch**
* Uses **CUDA GPU kernel** for computation
* Applies:

  * Blur (spatial filtering)
  * Color inversion
* Saves processed images automatically
* Logs execution for verification

---

## 🧠 Processing Pipeline

```id="p0m2sz"
Input Image → Blur Filter → Color Inversion → Output Image
```

---

## ⚙️ GPU Implementation Details

### 🔹 Blur

* Uses a **3×3 neighborhood averaging filter**
* Each pixel is computed using surrounding pixels

### 🔹 Inversion

* Each pixel value is transformed as:

```id="9y4m8x"
new_pixel = 255 - old_pixel
```

### 🔹 Parallelism

* Each CUDA thread processes one pixel
* Thousands of threads run in parallel

---

## 📂 Project Structure

```id="g9lq6t"
project-root/
│
├── README.md
├── Makefile (optional)
├── data/
│   ├── input/
│   └── output/
│
└── src/
    ├── main.cpp
    ├── image_io.cpp
    ├── image_io.h
    ├── kernel.cu
    ├── kernel.h
    ├── stb_image.h
    └── stb_image_write.h
```

---

## 📊 Dataset

* Contains **100+ images**
* Images are stored in:

```id="q6t3vn"
data/input/
```

* Output images are saved in:

```id="qv2r4x"
data/output/
```

---

## ⚠️ Note on Image Formats

The project uses `stb_image`, which does **not support TIFF images**.

👉 If using `.tiff` images:

* Convert them to `.png` before running

---

## 🛠️ Build Instructions

### Using NVCC (recommended)

```bash id="t7r2yx"
nvcc -std=c++17 src/main.cpp src/image_io.cpp src/kernel.cu -o app.exe
```

---

## ▶️ Run the Program

```bash id="v0l9mb"
./app.exe
```

---

## 🧪 Example Output

Console logs:

```id="v8y6ko"
Processed: image1.png
Processed: image2.png
Processed: image3.png
```

---

## 📸 Results

* Input: Original images
* Output:

  * Blurred (smooth appearance)
  * Inverted colors (dark ↔ light)

---

## ⚡ GPU Advantages

* Massive parallel processing
* Efficient handling of large datasets
* Faster than CPU for image operations

---

## 🔧 Future Improvements

* Add edge detection (Sobel filter)
* Add brightness/contrast control
* Implement command-line arguments
* Compare CPU vs GPU performance

---

## 📎 Submission Notes

This project satisfies assignment requirements:

* ✅ Uses CUDA GPU computation
* ✅ Processes large dataset (100+ images)
* ✅ Produces visible transformations
* ✅ Includes build and execution steps

---

## 👤 Author

Daksh

---

## 📜 License

This project is for academic purposes.
