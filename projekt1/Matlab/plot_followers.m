function plot_followers( ...
    a, v, position_diff, cars_count, tau, mi, lambda, gamma ...
)

h = 0.0001;
tspan = 0 : h : 50;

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

R = linspace(1, 0, cars_count);
G = linspace(0, 0, cars_count);
B = linspace(0, 1, cars_count);
colors = [R; G; B];

legend_labels = cell(1, cars_count);

hold on
for i = 1 : cars_count
    plot(tspan, y(2 * i, :), Color=colors(:, i));
    legend_labels{i} = int2str(i - 1);
end
legend_labels{1} = 'Leader';

legend(legend_labels);

title('Wpływ hamowania pojazdu na jadące za nim samochody')
ylabel('Speed[m/s]')
xlabel('Time[s]')

end