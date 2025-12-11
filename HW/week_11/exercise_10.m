% read swissroll.dat
data = load('swissroll.dat');
% sort data by three columns
data = sortrows(data, [1 2 3]);
figure;
h = scatter3(data(:,1), data(:,2), data(:,3), 10, 'filled');
title('Swiss Roll Data');
dist = (data(:,1) - 0.5).^2 + (data(:,2) - 0.5).^2;
h.CData = dist/max(dist);
axis equal;
colormap('jet');
colorbar;


% SNE
no_dims = 2;
[mappedX, mapping] = compute_mapping(data, 'SNE', no_dims);	
figure;
h = scatter(mappedX(:,1), mappedX(:,2), 10, 'filled');
h.CData = dist/max(dist);
title('Result of SNE');
colormap('jet');
% show plot
colorbar;

% t-SNE
no_dims = 2;
[mappedX, mapping] = compute_mapping(data, 'tSNE', no_dims);	
figure;
h = scatter(mappedX(:,1), mappedX(:,2), 10, 'filled');
h.CData = dist/max(dist);
title('Result of SNE');
colormap('jet');
% show plot
colorbar;