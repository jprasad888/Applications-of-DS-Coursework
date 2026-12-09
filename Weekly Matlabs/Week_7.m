% Lab: Histogram of Oriented Gradients (HoG)
clc; clear; close all;

%% Part 1: Matrix
I = [0 0 1 4 4 5;
    0 1 3 4 3 4;
    1 3 4 2 1 3;
    4 4 3 1 0 0;
    5 4 2 1 0 0;
    5 5 4 3 1 0];

hx = [-1 0 1];          % horizontal gradient filter
hy = [-1 0 1]';         % vertical gradient filter

% Two ways of padding: zeros, and copying the edge pixels
pads  = {0, 'replicate'};
names = {'Zero padding', 'Replicate padding'};

figure('Name', 'HoG of matrix');
for k = 1:2
    gx = imfilter(I, hx, pads{k});               % gx = right pixel - left pixel
    gy = imfilter(I, hy, pads{k});               % gy = lower pixel - upper pixel
    G  = sqrt(gx.^2 + gy.^2);                    % gradient magnitude
    theta = mod(atan2d(gy, gx), 180);            % direction in degrees (0-180)

    % HoG: 9 bins of 20 degrees, each pixel votes with its magnitude
    bin = min(floor(theta / 20) + 1, 9);
    H = accumarray(bin(:), G(:), [9 1])';

    fprintf('\n===== %s =====\n', names{k});
    disp('gx ='); disp(gx);
    disp('gy ='); disp(gy);
    disp('G ='); disp(round(G, 2));
    disp('theta ='); disp(round(theta, 1));
    disp('HoG (bins 0-20, 20-40, ... 160-180) ='); disp(round(H, 2));

    subplot(1,2,k); bar(10:20:170, H);
    xlabel('Angle (degrees)'); ylabel('Sum of magnitudes'); title(names{k});
end

%% Part 2: HoG feature for every frame of the football video
v = VideoReader('video (1).mp4');                % football video (note the space before "(1)")
features = [];
figure('Name', 'HoG of video');
n = 0;
while hasFrame(v)
    frame = im2gray(readFrame(v));
    [f, vis] = extractHOGFeatures(frame, 'CellSize', [16 16]);  % HoG of this frame
    n = n + 1;
    features(n, :) = f;                           % one row per frame

    if mod(n, 10) == 1                            % show every 10th frame (faster)
        imshow(frame); hold on; plot(vis); hold off;
        title(sprintf('Frame %d - HoG feature length %d', n, numel(f)));
        drawnow;
    end
end
fprintf('\nDone: %d frames, %d HoG values per frame\n', size(features, 1), size(features, 2));