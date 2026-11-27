clearvars, clc;

tau = 1;
f = @(t, y, i, tvec, yvec) shifted_equation(t, y, i, tvec, yvec, tau);

h = 0.0001;
tvec = -tau : h : 10;
i0 = ceil(tau / h + 1);
yvec = zeros(size(tvec));
yvec(1 : i0) = tvec(1 : i0);

y = euler(f, tvec, yvec, h, i0);

function dydt = ddefun(t, y, Z)
    ydelay = Z(:, 1);
    dydt = ydelay;
end

tspan = tvec(i0 : end);
delays = tau;
history = @(t) t;

options = ddeset(AbsTol=1e-15);
sol = dde23(@ddefun, delays, history, tspan, options);

hold on;
plot(tvec, y);
plot(sol.x, sol.y);
