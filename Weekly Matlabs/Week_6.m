% Lab: Template Matching (SAD, SSD, NCC)
clc; clear; close all;

%% Part 1: Biometric matrix and template
I = [0 0 1 4 4 5;
    0 1 3 4 3 4;
    1 3 4 2 1 3;
    4 4 3 1 0 0;
    5 4 2 1 0 0;
    5 5 4 3 1 0];
T = [1 0 0;
    1 0 0;
    3 1 0];

% Pad 1 layer with 'replicate' so the 3x3 template can sit on every pixel
% (copying edge values adds no fake zeros, so it is the best choice here)
P = padarray(I, [1 1], 'replicate');

SAD = zeros(6); SSD = zeros(6); NCC = zeros(6);
t = T - mean(T(:));                              % template minus its mean
for r = 1:6
    for c = 1:6
        W = P(r:r+2, c:c+2);                     % 3x3 window under the template
        SAD(r,c) = sum(abs(W - T), 'all');       % sum of absolute differences
        SSD(r,c) = sum((W - T).^2, 'all');       % sum of squared differences
        w = W - mean(W(:));
        NCC(r,c) = sum(w .* t, 'all') / sqrt(sum(w.^2, 'all') * sum(t.^2, 'all'));
    end
end
NCC(isnan(NCC)) = 0;                             % flat window -> no match

SAD, SSD, NCC = round(NCC, 3)

% Best match: smallest SAD/SSD, largest NCC (hand answer: all at row 5, col 5)
[r1, c1] = find(SAD == min(SAD(:)));  fprintf('SAD best at (%d,%d)\n', r1, c1);
[r2, c2] = find(SSD == min(SSD(:)));  fprintf('SSD best at (%d,%d)\n', r2, c2);
[r3, c3] = find(NCC == max(NCC(:)));  fprintf('NCC best at (%d,%d)\n', r3, c3);

%% Part 2: Football video - find the template in every frame
v = VideoReader('video.mp4');
v.CurrentTime = v.Duration / 2;                   % take a frame from the middle (first one is only grass)
first = readFrame(v);

% Draw a box around a player or the ball, then DOUBLE-CLICK inside the box
figure; imshow(first);
title('Drag a box around a player, then double-click inside it');
[tmpl, rect] = imcrop;
tmplG = im2gray(tmpl);
h = size(tmplG, 1);  w = size(tmplG, 2);

v.CurrentTime = 0;                                % go back to the start
figure('Name', 'Template matching');
while hasFrame(v)
    frame = readFrame(v);
    ncc = normxcorr2(tmplG, im2gray(frame));      % NCC over the whole frame
    [y, x] = find(ncc == max(ncc(:)), 1);         % best match (bottom-right corner)
    imshow(frame); hold on;
    rectangle('Position', [x-w+1, y-h+1, w, h], 'EdgeColor', 'r', 'LineWidth', 2);
    title(sprintf('Best NCC = %.2f', max(ncc(:)))); hold off;
    drawnow;
end