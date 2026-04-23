=========================================================
PROGRAM PENINGKATAN MUTU CITRA
Metode: Convolution / Mask Processing
Bahasa: MATLAB
=========================================================

CARA MENJALANKAN:
1. Buka MATLAB
2. Set Current Folder ke folder ini (PCD_Convolution)
3. Ketik di Command Window:
      main_convolution
4. Pilih gambar input (JPG/PNG/BMP/TIF)
5. Hasil akan tampil otomatis + disimpan di folder "output_convolution"

FILE:
- main_convolution.m   : Program utama
- apply_convolution.m  : Fungsi konvolusi manual
- README.txt           : Panduan ini

MASK YANG DIPROSES:
1. Average Filter 3x3   - Menghaluskan gambar
2. Gaussian Filter 3x3  - Menghaluskan dengan bobot Gaussian
3. Laplacian Sharpening - Mempertajam detail gambar
4. Sobel Horizontal     - Deteksi tepi horizontal
5. Sobel Vertikal       - Deteksi tepi vertikal
6. Sobel Gabungan       - Deteksi tepi lengkap (edge detection)

=========================================================
