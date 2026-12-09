% Lab: Multi-thresholding (Within-Class Variance, Entropy, Cross-Entropy)
clc; clear; close all;

%% Part 1: Matrix I
I = [0 0 1 4 4 5;
    0 1 3 4 3 4;
    1 3 4 2 1 3;
    4 4 3 1 0 0;
    5 4 2 1 0 0;
    5 5 4 3 1 0];
x = I(:);  N = numel(x);

% Try every pair of thresholds (t1 < t2) -> splits I into 3 classes
best = struct('wcv', [inf 0 0], 'ent', [-inf 0 0], 'ce', [inf 0 0]);
for t1 = 0:3
    for t2 = t1+1:4
        classes = {x(x <= t1), x(x > t1 & x <= t2), x(x > t2)};
        W = 0; H = 0; D = 0;
        for c = classes
            v = c{1};
            W = W + numel(v) * var(v, 1) / N;          % within-class variance
            q = histcounts(v, -0.5:1:5.5) / numel(v);  % class histogram
            q = q(q > 0);
            H = H - sum(q .* log(q));                  % entropy of the class
            nz = v(v > 0);
            D = D + sum(nz .* log(nz / mean(v))) / N;  % cross-entropy
        end
        if W < best.wcv(1), best.wcv = [W t1 t2]; end  % smallest variance wins
        if H > best.ent(1), best.ent = [H t1 t2]; end  % largest entropy wins
        if D < best.ce(1),  best.ce  = [D t1 t2]; end  % smallest cross-entropy wins
    end
end

% Hand answers: WCV -> (1,3)   Entropy -> (1,3)   Cross-entropy -> (0,2)
fprintf('Within-class variance: t1 = %d, t2 = %d\n', best.wcv(2:3));
fprintf('Entropy (Kapur):       t1 = %d, t2 = %d\n', best.ent(2:3));
fprintf('Min cross-entropy:     t1 = %d, t2 = %d\n', best.ce(2:3));

% Result matrices: 0 = low class, 1 = middle class, 2 = high class
L_wcv = (I > best.wcv(2)) + (I > best.wcv(3))
L_ent = (I > best.ent(2)) + (I > best.ent(3))
L_ce  = (I > best.ce(2))  + (I > best.ce(3))

%% Part 2: Week 5 images -> remove noise, then binary threshold (Otsu)
files = {'surveillance (2).png', 'sat (1).png'};
for k = 1:2
    img = imread(files{k});
    if ndims(img) == 3, img = rgb2gray(img); end   % colour -> grayscale

    clean = medfilt2(img, [3 3]);                  % median filter removes noise dots
    BW    = imbinarize(clean, graythresh(clean));  % Otsu = min within-class variance

    figure('Name', files{k});
    subplot(1,3,1); imshow(img);   title('Original');
    subplot(1,3,2); imshow(clean); title('Median filtered');
    subplot(1,3,3); imshow(BW);    title('Otsu threshold');
end