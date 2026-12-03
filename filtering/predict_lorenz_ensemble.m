% After a short EnKF spin-up on Lorenz, launch an open-loop ensemble forecast.
% Compares analysis RMSE, forecast RMSE vs lead time, and ensemble spread.

p = lorenz_params();
rng(3);

n_spin = floor(15 / p.dt);
n_fcst = floor(8 / p.dt);
H = [1, 0, 0];
R = p.R;
N = p.N_ens;
q_std = sqrt(p.Q_diag);

% Truth
n_total = n_spin + n_fcst;
x_true = zeros(3, n_total);
x = p.x0 + [0.2; -0.1; 0.3];
for k = 1:n_total
    x = rk4_step(@lorenz_f, (k-1)*p.dt, x, p.dt, p);
    x_true(:, k) = x;
end

obs_idx = p.obs_every:p.obs_every:n_spin;
y_obs = x_true(1, obs_idx) + sqrt(R) * randn(1, numel(obs_idx));

ens = repmat(p.x0, 1, N) + diag(sqrt(p.P0_diag)) * randn(3, N);
obs_ptr = 1;
ana_rmse = zeros(1, n_spin);

for k = 1:n_spin
    for i = 1:N
        ens(:, i) = rk4_step(@lorenz_f, (k-1)*p.dt, ens(:, i), p.dt, p);
        ens(:, i) = ens(:, i) + q_std .* randn(3, 1);
    end
    if obs_ptr <= numel(obs_idx) && k == obs_idx(obs_ptr)
        xbar = mean(ens, 2);
        A = p.inflation * (ens - xbar);
        ens = xbar + A;
        Pf = (A * A') / (N - 1);
        K = (Pf * H') / (H * Pf * H' + R);
        for i = 1:N
            y_pert = y_obs(obs_ptr) + sqrt(R) * randn;
            ens(:, i) = ens(:, i) + K * (y_pert - H * ens(:, i));
        end
        obs_ptr = obs_ptr + 1;
    end
    ana_rmse(k) = norm(mean(ens, 2) - x_true(:, k));
end

% Open-loop ensemble forecast (no obs, no process noise — pure dynamics)
fc_err = zeros(1, n_fcst);
fc_spr = zeros(1, n_fcst);
for ell = 1:n_fcst
    for i = 1:N
        ens(:, i) = rk4_step(@lorenz_f, (n_spin+ell-2)*p.dt, ens(:, i), p.dt, p);
    end
    xbar = mean(ens, 2);
    fc_err(ell) = norm(xbar - x_true(:, n_spin + ell));
    A = ens - xbar;
    fc_spr(ell) = sqrt(trace((A * A') / (N - 1)));
end

t_ana = (1:n_spin) * p.dt;
t_fc = (1:n_fcst) * p.dt;

figure('Name', 'Lorenz ensemble prediction');
subplot(2,1,1);
plot(t_ana, ana_rmse, 'b-', 'LineWidth', 1);
xlabel('t'); ylabel('||error||');
title('EnKF analysis error during spin-up');
grid on;

subplot(2,1,2);
plot(t_fc, fc_err, 'r-', t_fc, fc_spr, 'k--', 'LineWidth', 1);
xlabel('lead time');
ylabel('error / spread');
legend('forecast RMSE (ensemble mean)', 'ensemble spread', 'Location', 'best');
title('Open-loop forecast after last analysis');
grid on;

fprintf('Mean analysis RMSE (last third of spin-up): %.3f\n', ...
    mean(ana_rmse(floor(2*n_spin/3):end)));
fprintf('Forecast error at lead %.2f: %.3f\n', t_fc(end), fc_err(end));
