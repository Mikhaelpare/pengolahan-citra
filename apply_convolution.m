function output = apply_convolution(img, mask)
% APPLY_CONVOLUTION - Fungsi konvolusi manual 2D
%   img  : citra input (double, grayscale)
%   mask : kernel/mask konvolusi (3x3 atau lainnya)
%   output: citra hasil konvolusi (double)

[rows, cols] = size(img);
[mRows, mCols] = size(mask);

% Hitung padding
padR = floor(mRows / 2);
padC = floor(mCols / 2);

% Padding dengan zero-padding
img_padded = padarray(img, [padR padC], 0, 'both');

% Flip kernel (konvolusi sejati)
mask_flipped = rot90(mask, 2);

output = zeros(rows, cols);

for i = 1:rows
    for j = 1:cols
        region = img_padded(i:i+mRows-1, j:j+mCols-1);
        output(i, j) = sum(sum(region .* mask_flipped));
    end
end

end
