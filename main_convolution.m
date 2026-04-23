% =========================================================
% PROGRAM PENINGKATAN MUTU CITRA - CONVOLUTION (MASK PROCESSING)
% Mata Kuliah: Pengolahan Citra Digital
% =========================================================

clc; clear; close all;

% ---- Load Gambar ----
[filename, pathname] = uigetfile({'*.jpg;*.jpeg;*.png;*.bmp;*.tif', ...
    'Image Files (*.jpg,*.png,*.bmp,*.tif)'}, 'Pilih Gambar Input');

if isequal(filename, 0)
    disp('Tidak ada gambar dipilih. Program dihentikan.');
    return;
end

img_color = imread(fullfile(pathname, filename));

% Konversi ke grayscale jika berwarna
if size(img_color, 3) == 3
    img_gray = rgb2gray(img_color);
else
    img_gray = img_color;
end

img = double(img_gray);

% =========================================================
% DEFINISI MASK / KERNEL
% =========================================================

% 1. Smoothing - Average Filter (Low-pass)
mask_average = (1/9) * ones(3,3);

% 2. Smoothing - Gaussian Filter (Low-pass)
mask_gaussian = (1/16) * [1 2 1; 2 4 2; 1 2 1];

% 3. Sharpening - Laplacian (High-pass)
mask_laplacian = [0 -1 0; -1 5 -1; 0 -1 0];

% 4. Edge Detection - Sobel Horizontal
mask_sobel_h = [-1 -2 -1; 0 0 0; 1 2 1];

% 5. Edge Detection - Sobel Vertical
mask_sobel_v = [-1 0 1; -2 0 2; -1 0 1];

% =========================================================
% PROSES KONVOLUSI MANUAL
% =========================================================

result_average   = apply_convolution(img, mask_average);
result_gaussian  = apply_convolution(img, mask_gaussian);
result_laplacian = apply_convolution(img, mask_laplacian);
result_sobel_h   = apply_convolution(img, mask_sobel_h);
result_sobel_v   = apply_convolution(img, mask_sobel_v);

% Kombinasi Sobel (Edge Detection total)
result_sobel_combined = sqrt(result_sobel_h.^2 + result_sobel_v.^2);
result_sobel_combined = uint8(255 * mat2gray(result_sobel_combined));

% Clamp semua hasil ke [0, 255]
result_average   = uint8(min(max(result_average, 0), 255));
result_gaussian  = uint8(min(max(result_gaussian, 0), 255));
result_laplacian = uint8(min(max(result_laplacian, 0), 255));
result_sobel_h   = uint8(min(max(result_sobel_h, 0), 255));
result_sobel_v   = uint8(min(max(result_sobel_v, 0), 255));

% =========================================================
% TAMPILKAN HASIL
% =========================================================

figure('Name', 'Peningkatan Mutu Citra - Convolution/Mask Processing', ...
       'NumberTitle', 'off', 'Position', [50 50 1200 750]);

subplot(2,4,1);
imshow(img_gray); title('Citra Asli (Grayscale)', 'FontWeight','bold');

subplot(2,4,2);
imshow(result_average); title('Average Filter (3x3)', 'FontWeight','bold');

subplot(2,4,3);
imshow(result_gaussian); title('Gaussian Filter (3x3)', 'FontWeight','bold');

subplot(2,4,4);
imshow(result_laplacian); title('Sharpening (Laplacian)', 'FontWeight','bold');

subplot(2,4,5);
imshow(result_sobel_h); title('Sobel Horizontal', 'FontWeight','bold');

subplot(2,4,6);
imshow(result_sobel_v); title('Sobel Vertikal', 'FontWeight','bold');

subplot(2,4,7);
imshow(result_sobel_combined); title('Edge Detection (Sobel Gabungan)', 'FontWeight','bold');

subplot(2,4,8);
% Histogram perbandingan
plot(imhist(img_gray)/numel(img_gray), 'b'); hold on;
plot(imhist(result_laplacian)/numel(result_laplacian), 'r');
legend('Asli','Sharpening'); title('Histogram Perbandingan','FontWeight','bold');
xlabel('Intensitas'); ylabel('Frekuensi');

% =========================================================
% SIMPAN HASIL
% =========================================================

[~, name_only, ~] = fileparts(filename);
output_dir = fullfile(pathname, 'output_convolution');
if ~exist(output_dir, 'dir'), mkdir(output_dir); end

imwrite(result_average,        fullfile(output_dir, [name_only '_average.png']));
imwrite(result_gaussian,       fullfile(output_dir, [name_only '_gaussian.png']));
imwrite(result_laplacian,      fullfile(output_dir, [name_only '_laplacian_sharp.png']));
imwrite(result_sobel_h,        fullfile(output_dir, [name_only '_sobel_h.png']));
imwrite(result_sobel_v,        fullfile(output_dir, [name_only '_sobel_v.png']));
imwrite(result_sobel_combined, fullfile(output_dir, [name_only '_edge_detection.png']));

fprintf('\n==============================\n');
fprintf('PROSES SELESAI!\n');
fprintf('Hasil disimpan di folder: %s\n', output_dir);
fprintf('==============================\n');

% Tampilkan tabel mask yang digunakan
fprintf('\n--- MASK YANG DIGUNAKAN ---\n');
fprintf('\nAverage Filter (3x3):\n'); disp(mask_average);
fprintf('Gaussian Filter (3x3):\n'); disp(mask_gaussian);
fprintf('Laplacian Sharpening (3x3):\n'); disp(mask_laplacian);
fprintf('Sobel Horizontal (3x3):\n'); disp(mask_sobel_h);
fprintf('Sobel Vertikal (3x3):\n'); disp(mask_sobel_v);

