% Lab: Padding and Thresholding (Mean, Median, Within-Class Variance)
clc; clear; close all;

%% Part 1: Matrix I
I = [0 0 1 4 4 5;
    0 1 3 4 3 4;
    1 3 4 2 1 3;
    4 4 3 1 0 0;
    5 4 2 1 0 0;
    5 5 4 3 1 0];

figure('Name', 'Histogram'); histogram(I, -0.5:1:5.5); title('Histogram of I');

%% Part 2: 1-layer padding
zeroPad    = padarray(I, [1 1], 0)              % border of zeros
constPad   = padarray(I, [1 1], 9)              % border of a constant value (9)
reflectPad = I([2 1:end end-1], [2 1:end end-1]) % mirror, edge pixel not repeated
replicPad  = padarray(I, [1 1], 'replicate')    % copy the nearest edge pixel

%% Part 3: Thresholding the matrix (pixel > T becomes 1, else 0)
T_mean   = mean(I(:))                           % = 2.36
T_median = median(I(:))                         % = 3

% Within-class variance: try every threshold, keep the one with the lowest variance
levels = 0:4;
wcv = zeros(size(levels));
for k = 1:numel(levels)
    c1 = I(I <= levels(k));  c2 = I(I > levels(k));   % split into two classes
    wcv(k) = (numel(c1)*var(c1,1) + numel(c2)*var(c2,1)) / numel(I);
end
[~, best] = min(wcv);
T_wcv = levels(best)                            % = 2 (lowest within-class variance)

B_mean   = I > T_mean
B_median = I > T_median
B_wcv    = I > T_wcv

%% Part 4: Fingerprint image
img = imread('fp.png');
if ndims(img) == 3, img = rgb2gray(img); end    % colour -> grayscale

clean = medfilt2(img, [3 3]);                   % median filter: best for removing noise dots
x = double(clean);

F_mean   = x > mean(x(:));                      % mean threshold
F_median = x > median(x(:));                    % median threshold
F_wcv    = imbinarize(clean, graythresh(clean));% Otsu = minimum within-class variance

figure('Name', 'Fingerprint');
subplot(2,3,1); imshow(img);      title('Original');
subplot(2,3,2); imshow(clean);    title('Median filtered');
subplot(2,3,4); imshow(F_mean);   title('Mean threshold');
subplot(2,3,5); imshow(F_median); title('Median threshold');
subplot(2,3,6); imshow(F_wcv);    title('Within-class variance');