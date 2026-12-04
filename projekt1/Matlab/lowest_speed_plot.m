function lowest_speed_plot( ...
    a, v, position_diff, cars_count, tau, mi, lambda, gamma ...
    )

h = 0.01;
tspan = 0 : h : 100;

    function a = aleader(t, a)
        peak_a = a;
        t_stop = 2;
        break_t = 3;
        a = -peak_a * (t_stop <= t & t < t_stop + break_t) + ...
            peak_a * (t_stop + break_t <= t & t < t_stop + 2 * break_t);
    end

a_leader = aleader(tspan, a);
v_leader = cumsum(a_leader) * h + v;
x_leader = cumsum(v_leader) * h;

y = zeros(2 * cars_count, length(tspan));

y(1, :) = x_leader;
y(2, :) = v_leader;

i0 = ceil(1 / h);

for i = 2 : cars_count
    yvec = zeros(2, length(tspan));
    yvec(2, 1 : i0) = v;
    yvec(1, 1 : i0) = cumsum(yvec(2, 1 : i0)) * h - (i - 1) * position_diff;

    yprev = y(2 * (i - 1) - 1 : 2 * (i- 1), :);

    model = @(t, y, ic, tvec, yvec) car_model_eq(...
        t, y, ic, tvec, yvec, ...
        tau, mi, lambda, gamma, ...
        tspan, yprev(1, :), yprev(2, :) ...
        );

    y(2 * i - 1: 2 * i, :) = euler(model, tspan, yvec, h, i0);
end

v_min = zeros(1, cars_count);

hold on
for i = 1 : cars_count
    v_min(i) = min(y(2 * i, :));
end

plot(v_min, '-o');

title('Wpływ hamowania pojazdu na jadące za nim samochody')
ylabel('Lowest speed[m/s]')
xlabel('Car index')

end