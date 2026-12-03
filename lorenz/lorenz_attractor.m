% Integrate Lorenz-63 and plot the strange attractor.
% From repo root: addpath('config'); addpath('lorenz');

p = lorenz_params();
n = floor(p.t_end / p.dt);
x = p.x0;
X = zeros(3, n);

for k = 1:n
    x = rk4_step(@lorenz_f, (k-1)*p.dt, x, p.dt, p);
    X(:, k) = x;
end

i0 = floor(p.burn_in / p.dt) + 1;
Xb = X(:, i0:end);

figure('Name', 'Lorenz attractor');
plot3(Xb(1,:), Xb(2,:), Xb(3,:), 'b-', 'LineWidth', 0.4);
grid on; axis equal tight;
xlabel('x'); ylabel('y'); zlabel('z');
title(sprintf('Lorenz attractor (\\rho = %g)', p.rho));
view(30, 20);

figure('Name', 'Lorenz time series');
t = (i0:n) * p.dt;
plot(t, Xb(1,:), 'LineWidth', 0.8);
xlabel('t'); ylabel('x(t)');
title('Lorenz x-component after burn-in');
grid on;
