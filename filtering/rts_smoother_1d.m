% Fixed-interval RTS smoother vs Kalman filter on a 1-D LG random walk.
% Shows: smoother tracks truth better mid-window; P_smooth <= P_filter.

F = 1.0;
H = 1.0;
Q = 0.01;
R = 0.25;
N = 200;
m0 = 0;
P0 = 1;

rng(0);
x_true = zeros(1, N);
x_true(1) = m0 + sqrt(P0) * randn;
for k = 2:N
    x_true(k) = F * x_true(k-1) + sqrt(Q) * randn;
end
y = H * x_true + sqrt(R) * randn(1, N);

% Forward KF (store filter and predictor moments)
m  = zeros(1, N);
P  = zeros(1, N);
m_pred = zeros(1, N);
P_pred = zeros(1, N);

m_prev = m0;
P_prev = P0;
for k = 1:N
    m_pred(k) = F * m_prev;
    P_pred(k) = F * P_prev * F + Q;

    S = H * P_pred(k) * H + R;
    K = P_pred(k) * H / S;
    m(k) = m_pred(k) + K * (y(k) - H * m_pred(k));
    P(k) = (1 - K * H) * P_pred(k);

    m_prev = m(k);
    P_prev = P(k);
end

% Backward RTS
m_s = zeros(1, N);
P_s = zeros(1, N);
m_s(N) = m(N);
P_s(N) = P(N);
for k = N-1:-1:1
    G = P(k) * F / P_pred(k+1);
    m_s(k) = m(k) + G * (m_s(k+1) - m_pred(k+1));
    P_s(k) = P(k) + G * (P_s(k+1) - P_pred(k+1)) * G;
end

rmse_f = sqrt(mean((m - x_true).^2));
rmse_s = sqrt(mean((m_s - x_true).^2));

figure('Name', 'Filter vs RTS smoother');
subplot(2,1,1);
plot(1:N, x_true, 'k-', 1:N, m, 'b-', 1:N, m_s, 'r-', 'LineWidth', 1);
legend('truth', sprintf('filter (RMSE %.3f)', rmse_f), ...
    sprintf('RTS (RMSE %.3f)', rmse_s), 'Location', 'best');
ylabel('x'); title('Fixed-interval smoothing');
grid on;

subplot(2,1,2);
plot(1:N, P, 'b-', 1:N, P_s, 'r-', 'LineWidth', 1);
legend('P_{k|k}', 'P_{k|N}', 'Location', 'best');
xlabel('k'); ylabel('variance');
title('Filter variance vs smoother variance');
grid on;

fprintf('RMSE filter = %.4f\n', rmse_f);
fprintf('RMSE RTS    = %.4f\n', rmse_s);
fprintf('Mean P_filter = %.4f, Mean P_smooth = %.4f\n', mean(P), mean(P_s));
