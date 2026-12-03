% EKF on Lorenz-63: observe x with Gaussian noise; assimilate every obs_every steps.

p = lorenz_params();
rng(1);

n = floor(p.t_end / p.dt);
H = [1, 0, 0];
Q = diag(p.Q_diag);
R = p.R;

x_true = zeros(3, n);
x = p.x0 + [0.1; -0.05; 0.2];
for k = 1:n
    x = rk4_step(@lorenz_f, (k-1)*p.dt, x, p.dt, p);
    x_true(:, k) = x;
end

obs_idx = p.obs_every:p.obs_every:n;
y_obs = x_true(1, obs_idx) + sqrt(R) * randn(1, numel(obs_idx));

x_ekf = zeros(3, n);
P = diag(p.P0_diag);
x = p.x0;
x_prev = p.x0;
obs_ptr = 1;

for k = 1:n
    F = eye(3) + p.dt * lorenz_jacobian(x_prev, p);
    x = rk4_step(@lorenz_f, (k-1)*p.dt, x, p.dt, p);
    P = F * P * F' + Q;

    if obs_ptr <= numel(obs_idx) && k == obs_idx(obs_ptr)
        S = H * P * H' + R;
        K = (P * H') / S;
        x = x + K * (y_obs(obs_ptr) - H * x);
        P = (eye(3) - K * H) * P;
        obs_ptr = obs_ptr + 1;
    end

    x_ekf(:, k) = x;
    x_prev = x;
end

rmse = sqrt(mean(sum((x_ekf - x_true).^2, 1)));
t = (1:n) * p.dt;

figure('Name', 'EKF Lorenz');
subplot(3,1,1);
plot(t, x_true(1,:), 'k', t, x_ekf(1,:), 'b', obs_idx*p.dt, y_obs, 'g.');
ylabel('x'); legend('truth','EKF','obs', 'Location', 'best');
title(sprintf('EKF on Lorenz (RMSE = %.3f)', rmse));
grid on;
subplot(3,1,2);
plot(t, x_true(2,:), 'k', t, x_ekf(2,:), 'b');
ylabel('y'); grid on;
subplot(3,1,3);
plot(t, x_true(3,:), 'k', t, x_ekf(3,:), 'b');
ylabel('z'); xlabel('t'); grid on;
