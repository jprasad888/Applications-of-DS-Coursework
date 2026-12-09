% Lab: Bilinear Interpolation (2x2 -> 4x4, and Lenna image)
clc; clear; close all;

%% Part 1: 2x2 matrix -> 4x4 matrix
A = [10 20;
    30 40];

% Expected answer from the lab sheet
target = [10 12 17 20;
    15 17 22 25;
    25 27 32 35;
    30 32 37 40];

% Solution 1: MATLAB bilinear resize, decimals cut off (floor)
B1 = floor(imresize(A, 2, 'bilinear'))     % 12.5 -> 12, 17.5 -> 17
if isequal(B1, target), disp('Solution 1 matches the lab sheet!'); end

% Solution 2: same bilinear resize, but rounded instead of cut off
B2 = round(imresize(A, 2, 'bilinear'))     % 12.5 -> 13, 17.5 -> 18

% Solution 3: corner-aligned grid (new points at 1, 1.33, 1.67, 2)
[X, Y] = meshgrid(linspace(1, 2, 4));
B3 = round(interp2(A, X, Y, 'linear'))     % 10, 13, 17, 20 ...

% => More than one 4x4 answer is possible, depending on where the new
%    pixels are placed and how decimals are rounded.

%% Part 2: Lenna image
img = imread('colour.jpg');                % Lenna image
big = imresize(img, 2, 'bilinear');        % make it 2x bigger with bilinear interpolation

fprintf('Original size: %d x %d\n', size(img, 1), size(img, 2));
fprintf('New size:      %d x %d\n', size(big, 1), size(big, 2));

figure('Name', 'Bilinear interpolation');
subplot(1,2,1); imshow(img); title('Original Lenna');
subplot(1,2,2); imshow(big); title('Bilinear 2x');

% Zoom into the same small area to see the smoothing
figure('Name', 'Zoomed view');
subplot(1,2,1); imshow(img(100:150, 100:150, :));  title('Original (zoom)');
subplot(1,2,2); imshow(big(200:300, 200:300, :));  title('Bilinear (zoom)');