clc, clearvars;

h = 0.001;
tspan = 0 : h : 30;


function a = aleader(t)
    a =  5 * (2 <= t & t < 5) + ...
         -5 * (5 <= t & t < 9);
end

v0 = 10;
a_leader = aleader(tspan);
v_leader = cumsum(a_leader) * h + v0;
x_leader = cumsum(v_leader) * h;

tau = 0.7;
mi = 1.1;
lambda = 1;
gamma = 0.8;

cars_count = 5;
i0 = ceil(1 / h);
y = zeros(2 * cars_count, length(tspan));

start_speed = 5;
position_diff = 20;

y(1, :) = x_leader;
y(2, :) = v_leader;

for i = 2 : cars_count
    yvec = zeros(2, length(tspan));
    yvec(2, 1 : i0) = start_speed;
    yvec(1, 1 : i0) = cumsum(yvec(2, 1 : i0)) * h - i * position_diff;

    yprev = y(2 * (i - 1) - 1 : 2 * (i- 1), :);

    model = @(t, y, ic, tvec, yvec) car_model_eq(...
        t, y, ic, tvec, yvec, ...
        tau, mi, lambda, gamma, ...
        tspan, yprev(1, :), yprev(2, :) ...
        );

    y(2 * i - 1: 2 * i, :) = euler(model, tspan, yvec, h, i0);
end



hold on
legend;
for i = 1 : cars_count
    plot(tspan, y(2 * i - 1, :));
end

legend('Leader', '1', '2', '3', '4')


