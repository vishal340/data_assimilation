% Sensitive dependence: two nearby Lorenz ICs; log separation vs time.

p = lorenz_params();
n = floor(p.t_end / p.dt);

x1 = p.x0;
x2 = p.x0 + [p.eps_ic; 0; 0];
sep = zeros(1, n);

for k = 1:n
    x1 = rk4_step(@lorenz_f, (k-1)*p.dt, x1, p.dt, p);
    x2 = rk4_step(@lorenz_f, (k-1)*p.dt, x2, p.dt, p);
    sep(k) = norm(x1 - x2);
end

t = (1:n) * p.dt;

figure('Name', 'IC sensitivity');
semilogy(t, sep, 'LineWidth', 1);
xlabel('t'); ylabel('||x_1 - x_2||');
title(sprintf('Separation from \\epsilon = %g', p.eps_ic));
grid on;

% Rough Lyapunov estimate from early exponential growth
mask = (t > 2) & (t < 12) & (sep > 0) & (sep < 1);
if nnz(mask) > 10
    c = polyfit(t(mask), log(sep(mask)), 1);
    hold on;
    semilogy(t(mask), exp(polyval(c, t(mask))), 'r--', 'LineWidth', 1.2);
    legend('separation', sprintf('fit \\lambda \\approx %.2f', c(1)), ...
        'Location', 'best');
end
