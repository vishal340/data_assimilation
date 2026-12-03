% Multi-step prediction vs filtering on a 1-D LG model.
% From each analysis time t0, open-loop predict for leads 1..Lmax;
% compare lead-time RMSE and predicted variance to the filter (lead 0).

F = 1.0;
H = 1.0;
Q = 0.05;
R = 0.25;
N = 300;
Lmax = 40;
m0 = 0;
P0 = 1;

rng(1);
x_true = zeros(1, N);
x_true(1) = m0 + sqrt(P0) * randn;
for k = 2:N
    x_true(k) = F * x_true(k-1) + sqrt(Q) * randn;
end
y = H * x_true + sqrt(R) * randn(1, N);

% Full filter
m = zeros(1, N);
P = zeros(1, N);
m_prev = m0;
P_prev = P0;
for k = 1:N
    mp = F * m_prev;
    Pp = F * P_prev * F + Q;
    S = H * Pp * H + R;
    K = Pp * H / S;
    m(k) = mp + K * (y(k) - H * mp);
    P(k) = (1 - K * H) * Pp;
    m_prev = m(k);
    P_prev = P(k);
end

% Open-loop forecasts from every t0 that has room for Lmax leads
t0_list = 1:(N - Lmax);
n0 = numel(t0_list);
err = zeros(Lmax + 1, n0);
var_pred = zeros(Lmax + 1, n0);

for j = 1:n0
    t0 = t0_list(j);
    m_fc = m(t0);
    P_fc = P(t0);
    err(1, j) = m_fc - x_true(t0);
    var_pred(1, j) = P_fc;
    for ell = 1:Lmax
        m_fc = F * m_fc;
        P_fc = F * P_fc * F + Q;
        err(ell + 1, j) = m_fc - x_true(t0 + ell);
        var_pred(ell + 1, j) = P_fc;
    end
end

leads = 0:Lmax;
rmse = sqrt(mean(err.^2, 2));
spread = sqrt(mean(var_pred, 2));

figure('Name', 'Prediction skill vs lead time');
plot(leads, rmse, 'b-o', leads, spread, 'r--', 'LineWidth', 1);
xlabel('lead \ell');
ylabel('RMSE / spread');
legend('RMSE of predictor', 'rms predicted std', 'Location', 'best');
title('Open-loop prediction: error growth and uncertainty');
grid on;

% Snapshot: one forecast launched at mid-window
t0 = floor(N/3);
m_fc = zeros(1, Lmax + 1);
P_fc = zeros(1, Lmax + 1);
m_fc(1) = m(t0);
P_fc(1) = P(t0);
for ell = 1:Lmax
    m_fc(ell + 1) = F * m_fc(ell);
    P_fc(ell + 1) = F * P_fc(ell) * F + Q;
end
tt = t0:(t0 + Lmax);

figure('Name', 'Single forecast plume');
plot(1:N, x_true, 'k-', 1:N, m, 'b-', 'LineWidth', 0.8);
hold on;
plot(tt, m_fc, 'r-', 'LineWidth', 1.5);
plot(tt, m_fc + 2*sqrt(P_fc), 'r--', tt, m_fc - 2*sqrt(P_fc), 'r--');
xline(t0, 'k:');
legend('truth', 'filter', 'forecast mean', '\pm2\sigma', 'Location', 'best');
xlabel('k'); ylabel('x');
title(sprintf('Forecast launched at k = %d', t0));
grid on;
xlim([t0 - 20, t0 + Lmax + 10]);

fprintf('Lead-0 (analysis) RMSE = %.4f\n', rmse(1));
fprintf('Lead-%d RMSE = %.4f\n', Lmax, rmse(end));
fprintf('Climatological var ~ Q/(1-F^2) if |F|<1; here F=1 so P grows ~ k*Q\n');
