clear;
clc;
close all;
clearvars;
clc;

h = 0.01; % krok
T = 5; % przedział to 0..=T

% brzegowe
y0_a = [8; 6; 3];
y0_b = [10; 50; 20];

[t_a1, y_a1] = ab(@rownanie_a, y0_a, h, T);
[t_a2, y_a2] = trapezy(@rownanie_a, y0_a, h, T);

[t_b1, y_b1] = ab(@rownanie_b, y0_b, h, T);
[t_b2, y_b2] = trapezy(@rownanie_b, y0_b, h, T);

% testowe ode45
[t_a_ode, y_a_ode] = ode45(@rownanie_a, [0 T], y0_a);
[t_b_ode, y_b_ode] = ode45(@rownanie_b, [0 T], y0_b);

zmienne = ['x', 'y', 'z'];
figure;
sgtitle('rownanie a');
grid on;

for i = 1:3
    subplot(3, 1, i);
    hold on;

    plot(t_a1, y_a1(i, :), 'r-');

    plot(t_a2, y_a2(i, :), 'g-');

    plot(t_a_ode, y_a_ode(:, i), "b-");

    xlabel('t');
    ylabel(zmienne(i));
end

figure;
sgtitle('rownanie b');
grid on;

for i = 1:3
    subplot(3, 1, i);
    hold on;

    plot(t_b1, y_b1(i, :), 'r-');

    plot(t_b2, y_b2(i, :), 'g-');

    plot(t_b_ode, y_b_ode(:, i), 'b-');

    xlabel('t');
    ylabel(zmienne(i));
    legend('AB', 'Trapezy', 'ode45');
end
