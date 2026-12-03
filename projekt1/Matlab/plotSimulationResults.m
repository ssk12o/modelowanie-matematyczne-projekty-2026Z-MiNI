function [] = plotSimulationResults(numer)
    % Funkcja wyświetla graficznie wyniki symulacji przeprowadzonej dla
    % auta o podanym numerze (lub domyślnie 04). Grafowana jest pozycja i
    % prędkość w ruchu wraz oryginałem (punkty) i splinem.

    if nargin < 1
        numer = "04";
    end

    persistent call_number

    if isempty(call_number)
        call_number = 0;
    end
    call_number = call_number + 1;

    colors = lines(20);

    color_follower = colors(mod(2 * call_number - 2, 20) + 1, :);
    color_leader   = colors(mod(2 * call_number - 1, 20) + 1, :);

    % właściwe działanie
    rm = readmatrix("../Dane/car_" + numer + ".csv");

    t_time = rm(:, 1);
    s_follower = rm(:, 2);
    s_leader   = rm(:, 3);

    t_time = t_time - t_time(1);

    smooth_param = 0.9;

    f_follower = get_spline(t_time, s_follower, smooth_param);
    f_leader = get_spline(t_time, s_leader, smooth_param);

    s_follower_smooth = f_follower(t_time);
    s_leader_smooth = f_leader(t_time);

    v_follower = differentiate(f_follower, t_time);
    v_leader = differentiate(f_leader,   t_time);

    [~, ~, ~, ~, ~, t_simulated, s_simulated, v_simulated] = estimateParamethers(numer);

    % s(t)
    figure(1);
    hold on;
    grid on;

    plot(t_time, s_follower, '.', 'Color', color_follower, 'DisplayName', "raw points follower");
    plot(t_time, s_follower_smooth, '-', 'Color', color_follower, 'DisplayName', "follower spline");

    plot(t_simulated, s_simulated, '.',  'DisplayName', "s estimated");

    plot(t_time, s_leader, '.', 'Color', color_leader, 'DisplayName', "raw points leader");
    plot(t_time, s_leader_smooth, '-', 'Color', color_leader, 'DisplayName', "leader spline");

    xlabel('Time [s]');
    ylabel('Position [m]');
    title("s(t) car-" + numer);
    legend('show', 'Location', 'best');

    % v(t)
    figure(2);
    hold on;
    grid on;
    plot(t_simulated, v_simulated, '-', 'DisplayName', "simulated v");
    plot(t_time, v_follower, '-', 'Color', color_follower, 'DisplayName', "v follower");
    plot(t_time, v_leader,   '-', 'Color', color_leader, 'DisplayName', "v leader");
    xlabel('Time [s]');
    ylabel('Speed [m/s]');
    title("v(t) car-" + numer);
    legend('show', 'Location', 'best');
end

function f = get_spline(t, s, smooth_param)
    if isempty(smooth_param)
        f = fit(t, s, 'smoothingspline');
        return
    else
        f = fit(t, s, 'smoothingspline', 'SmoothingParam', smooth_param);
        return
    end
end
