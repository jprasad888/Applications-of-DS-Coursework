% White top-hat and Black top-hat

I = [10 20 85 97 55;
    40 60 70 66 52;
    9 70 90 87 12;
    15 54 33 60 11;
    6 26 73 59  9];

S = strel('square', 3);      % 3x3 structuring element of ones

WTH = imtophat(I, S)         % I - opening  (bright details)
BTH = imbothat(I, S)         % closing - I  (dark details)

% Corners: hand answer is WTH = 0, 0 and BTH = 50, 51
corners_WTH = [WTH(1,1) WTH(5,5)]
corners_BTH = [BTH(1,1) BTH(5,5)]

% Show the three matrices as images
names = {'Original I', 'White top-hat', 'Black top-hat'};
M = {I, WTH, BTH};
figure;
for k = 1:3
    subplot(1,3,k); imagesc(M{k}); colormap gray; axis image; title(names{k});
    [c, r] = meshgrid(1:5);                          % pixel positions
    text(c(:), r(:), num2str(M{k}(:)), 'Color', 'r', 'HorizontalAlignment', 'center');
end