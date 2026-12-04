clc, clearvars;

tau = 0.5;
mi = 0.5;
lambda = 3;
gamma = 0.5;

a = 4;
start_speed = 20;
position_diff = 30;

 %plot_followers( ...
 %    a, start_speed, position_diff, 30, tau, mi, lambda, gamma ...
 %);

lowest_speed_plot( ...
    a, start_speed, position_diff, 30, tau, mi, lambda, gamma ...
    );




