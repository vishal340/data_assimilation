% Stochastic EnKF on Lorenz-63 (observe x).

p = lorenz_params();
rng(2);

n = floor(p.t_end / p.dt);
H = [1, 0, 0];
R = p.R;
N = p.N_ens;
q_std = sqrt(p.Q_diag);

x_true = zeros(3, n);
x = p.x0 + [0.1; -0.05; 0.2];
for k = 1:n
    x = rk4_step(@lorenz_f, (k-1)*p.dt, x, p.dt, p);
    x_true(:, k) = x;
end

obs_idx = p.obs_every:p.obs_every:n;
y_obs = x_true(1, obs_idx) + sqrt(R) * randn(1, numel(obs_idx));

ens = repmat(p.x0, 1, N) + diag(sqrt(p.P0_diag)) * randn(3, N);
x_ens_mean = zeros(3, n);
obs_ptr = 1;

for k = 1:n
    for i = 1:N
        ens(:, i) = rk4_step(@lorenz_f, (k-1)*p.dt, ens(:, i), p.dt, p);
        ens(:, i) = ens(:, i) + q_std .* randn(3, 1);
    end

    if obs_ptr <= numel(obs_idx) && k == obs_idx(obs_ptr)
        xbar = mean(ens, 2);
        A = ens - xbar;
        A = p.inflation * A;
        ens = xbar + A;

        Pf = (A * A') / (N - 1);
        S = H * Pf * H' + R;
        K = (Pf * H') / S;

        for i = 1:N
            y_pert = y_obs(obs_ptr) + sqrt(R) * randn;
            ens(:, i) = ens(:, i) + K * (y_pert - H * ens(:, i));
        end
        obs_ptr = obs_ptr + 1;
    end

    x_ens_mean(:, k) = mean(ens, 2);
end

rmse = sqrt(mean(sum((x_ens_mean - x_true).^2, 1)));
t = (1:n) * p.dt;

figure('Name', 'EnKF Lorenz');
subplot(3,1,1);
plot(t, x_true(1,:), 'k', t, x_ens_mean(1,:), 'r', obs_idx*p.dt, y_obs, 'g.');
ylabel('x'); legend('truth','EnKF mean','obs', 'Location', 'best');
title(sprintf('EnKF on Lorenz (N = %d, RMSE = %.3f)', N, rmse));
grid on;
subplot(3,1,2);
plot(t, x_true(2,:), 'k', t, x_ens_mean(2,:), 'r');
ylabel('y'); grid on;
subplot(3,1,3);
plot(t, x_true(3,:), 'k', t, x_ens_mean(3,:), 'r');
ylabel('z'); xlabel('t'); grid on;
