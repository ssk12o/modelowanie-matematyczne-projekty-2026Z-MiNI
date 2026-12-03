function [] = plotSpeeds(numer, use_spline, smooth_param)
    % funkcja wczytuje car_XX.csv oraz s, v, i a od t z odszumianiem za pomocą
    % fit z smoothing spline.
    %
    % usage i argumenty
    %   plotSpeeds()                 % car_04, z fit
    %   plotSpeeds("04", false)      % auto 04 bez wygładzania
    %   plotSpeeds("04", true, 0.9)  % fit z parametrem 0.9
    %   plotSpeeds("04", true)

    if nargin < 1
        numer = "04";
    end
    if nargin < 2
        use_spline = true;
    end
    if nargin < 3
        smooth_param = [];
    end

    % teraz powinno robić ładne kolorki, coś w stylu static
    persistent call_number

    if isempty(call_number)
        call_number = 0;
    end
    call_number = call_number + 1;

    colors = lines(20);

    color_follower = colors(mod(2 * call_number - 2, 20) + 1, :);
    color_leader   = colors(mod(2 * call_number - 1, 20) + 1, :);

    if ~use_spline
        info = "raw";
    elseif isempty(smooth_param)
        info = "spline fit";
    else
        info = "spline " + string(smooth_param);
    end

    label_follower = "follower - " + info;
    label_leader   = "leader - " + info;

    % właściwe działanie
    rm = readmatrix("../Dane/car_" + numer + ".csv");

    [t_time, idx] = unique(rm(:, 1), 'sorted');
    s_follower = rm(idx, 2);
    s_leader   = rm(idx, 3);

    if use_spline
        f_follower = get_spline(t_time, s_follower, smooth_param);
        f_leader = get_spline(t_time, s_leader, smooth_param);

        s_follower_smooth = f_follower(t_time);
        s_leader_smooth = f_leader(t_time);

        [v_follower, a_follower] = differentiate(f_follower, t_time);
        [v_leader, a_leader] = differentiate(f_leader,   t_time);
    else
        v_follower = gradient(s_follower, t_time);
        v_leader = gradient(s_leader, t_time);
        a_follower = gradient(v_follower, t_time);
        a_leader = gradient(v_leader, t_time);
    end

    % s(t)
    figure(1);
    hold on;
    grid on;
    if use_spline
        plot(t_time, s_follower, '.', 'Color', color_follower, 'DisplayName', "points followre");
        plot(t_time, s_follower_smooth, '-', 'Color', color_follower, 'DisplayName', label_follower);

        plot(t_time, s_leader, '.', 'Color', color_leader, 'DisplayName', "points leader");
        plot(t_time, s_leader_smooth, '-', 'Color', color_leader, 'DisplayName', label_leader);
    else
        plot(t_time, s_follower, '-', 'Color', color_follower, 'DisplayName', label_follower);

        plot(t_time, s_leader, '-', 'Color', color_leader, 'DisplayName', label_leader);
    end
    xlabel('Time [s]');
    ylabel('Position [m]');
    title("s(t) car-" + numer);
    legend('show', 'Location', 'best');

    % v(t)
    figure(2);
    hold on;
    grid on;
    plot(t_time, v_follower, '-', 'Color', color_follower, 'DisplayName', label_follower);
    plot(t_time, v_leader,   '-', 'Color', color_leader, 'DisplayName', label_leader);
    xlabel('Time [s]');
    ylabel('Speed [m/s]');
    title("v(t) car-" + numer);
    legend('show', 'Location', 'best');

    % a(t)
    figure(3);
    hold on;
    grid on;
    plot(t_time, a_follower, '-', 'Color', color_follower, 'DisplayName', label_follower);
    plot(t_time, a_leader,   '-', 'Color', color_leader, 'DisplayName', label_leader);
    xlabel('Time [s]');
    ylabel('Acceleration [m/s^2]');
    title("a(t) car-" + numer);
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
