% 1-D linear KF demo: random-walk truth, noisy observations.

F = 1.0;
H = 1.0;
Q = 0.01;
R = 0.25;
N = 200;

rng(0);
x_true = zeros(1, N);
y_obs  = zeros(1, N);
x_true(1) = 0;
for k = 2:N
    x_true(k) = F * x_true(k-1) + sqrt(Q) * randn;
end
y_obs = H * x_true + sqrt(R) * randn(1, N);

x_hat = zeros(1, N);
P     = zeros(1, N);
x_hat(1) = 0;
P(1) = 1;

for k = 2:N
    x_pred = F * x_hat(k-1);
    P_pred = F * P(k-1) * F + Q;

    S = H * P_pred * H + R;
    K = P_pred * H / S;
    x_hat(k) = x_pred + K * (y_obs(k) - H * x_pred);
    P(k) = (1 - K * H) * P_pred;
end

rmse = sqrt(mean((x_hat - x_true).^2));

figure('Name', '1-D Kalman filter');
plot(1:N, x_true, 'k-', 1:N, y_obs, 'g.', 1:N, x_hat, 'b-', 'LineWidth', 1);
legend('truth', 'obs', 'KF', 'Location', 'best');
xlabel('k'); ylabel('x');
title(sprintf('1-D KF (RMSE = %.3f)', rmse));
grid on;

figure('Name', 'KF variance');
plot(1:N, P, 'LineWidth', 1);
xlabel('k'); ylabel('P_k');
title('Posterior variance');
grid on;
