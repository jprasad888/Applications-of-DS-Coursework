% Lab: Mean, Median and Gaussian filtering (3x3, sigma = sqrt(3))
clc; clear; close all;

%% Part 1: Filters on the 5x5 matrix
I = [10 20 85 97 55;
    40 60 70 66 52;
    9 70 90 87 12;
    15 54 33 60 11;
    6 26 73 59  9];

meanK  = ones(3)/9;                         % 3x3 mean filter
gaussK = fspecial('gaussian', 3, sqrt(3));  % 3x3 Gaussian filter, sigma = sqrt(3)

% 'replicate' / 'symmetric' copy the edge pixels outward (same as the long code)
meanI   = imfilter(I, meanK,  'replicate');
medianI = medfilt2(I, [3 3],  'symmetric');
gaussI  = imfilter(I, gaussK, 'replicate');

disp('Original:');        disp(I);
disp('Mean filter:');     disp(meanI);
disp('Median filter:');   disp(medianI);
disp('Gaussian kernel:'); disp(gaussK);
disp('Gaussian filter:'); disp(gaussI);

% Show the matrix results as pictures
R = {I, meanI, medianI, gaussI};
T = {'Original Matrix', 'Mean Filter', 'Median Filter', 'Gaussian Filter'};
figure('Name', 'Matrix Filtering Results');
for k = 1:4
    subplot(2,2,k); imagesc(R{k}); axis image; colorbar; title(T{k});
end
colormap gray;

%% Part 2: Use the same filters on both images in the "Noisy image: Sensing" folder
folder = pwd;                               % images are in the same folder as this file (WEEK-LABS)
files  = [dir(fullfile(folder, '*.png')); dir(fullfile(folder, '*.jpg')); ...
    dir(fullfile(folder, '*.jpeg')); dir(fullfile(folder, '*.bmp')); ...
    dir(fullfile(folder, '*.tif'))];
files  = {files.name};                      % list of image names in the folder
if isempty(files), error('No images found in folder: %s', folder); end

for k = 1:numel(files)
    img = imread(fullfile(folder, files{k}));
    if ndims(img) == 3, img = rgb2gray(img); end   % colour -> grayscale

    figure('Name', files{k});
    subplot(2,2,1); imshow(img);                                  title('Original Noisy Image');
    subplot(2,2,2); imshow(imfilter(img, meanK,  'replicate'));   title('Mean Filter');
    subplot(2,2,3); imshow(medfilt2(img, [3 3],  'symmetric'));   title('Median Filter');
    subplot(2,2,4); imshow(imfilter(img, gaussK, 'replicate'));   title('Gaussian Filter');
    sgtitle(files{k});
    fprintf('Processed image: %s\n', files{k});
end