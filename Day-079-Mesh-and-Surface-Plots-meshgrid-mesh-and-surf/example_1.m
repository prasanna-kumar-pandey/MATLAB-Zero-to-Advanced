% Day 079 · Mesh and Surface Plots: meshgrid, mesh and surf — A hill and a valley
% Run: open this file in MATLAB and press Run (or type example_1 in the Command Window)

% A small landscape: one hill and one valley
x = -4:0.2:4;
y = -3:0.2:3;
[X, Y] = meshgrid(x, y);
hill   = 5*exp(-((X - 1.4).^2 + (Y - 0.6).^2));       % top near (1.4, 0.6)
valley = 3*exp(-((X + 1.6).^2 + (Y + 0.8).^2)/2);     % bottom near (-1.6, -0.8)
Z = hill - valley;
subplot(1, 2, 1); mesh(X, Y, Z); title('mesh'); xlabel('x'); ylabel('y'); zlabel('height')
subplot(1, 2, 2); surf(X, Y, Z); title('surf'); xlabel('x'); ylabel('y'); zlabel('height')
colorbar
size(X)                           % 31 y-values x 41 x-values
highest = max(Z(:))               % close to 5
lowest  = min(Z(:))               % close to -3
