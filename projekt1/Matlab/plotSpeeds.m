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
       
    rm = readmatrix("../Dane/car_" + numer + ".csv");
    
    [t_time, idx] = unique(rm(:, 1), 'sorted');
    s_follower = rm(idx, 2);
    s_leader   = rm(idx, 3);
    
    info = "raw";
    if use_spline
        info = "smoothed";
        f_follower = get_spline(t_time, s_follower, smooth_param);
        f_leader   = get_spline(t_time, s_leader, smooth_param);
    
        s_follower_smooth = f_follower(t_time);
        s_leader_smooth   = f_leader(t_time);
        
        [v_follower, a_follower] = differentiate(f_follower, t_time);
        [v_leader, a_leader] = differentiate(f_leader,   t_time);
    else
        v_follower = gradient(s_follower, t_time);
        v_leader = gradient(s_leader, t_time);
        a_follower = gradient(v_follower, t_time);
        a_leader = gradient(v_leader, t_time);
    end
    
    % s(t)
    figure(1); hold on; grid on;
    if use_spline
        plot(t_time, s_follower, 'r.', 'MarkerSize', 6, 'DisplayName', 'Follower (pomiar)');
        plot(t_time, s_follower_smooth, 'r-', 'LineWidth', 1.5, 'DisplayName', 'Follower (spline)');
        plot(t_time, s_leader, 'g.', 'MarkerSize', 6, 'DisplayName', 'Leader (pomiar)');
    plot(t_time, s_leader_smooth, 'g-', 'LineWidth', 1.5, 'DisplayName', 'Leader (spline)');
    else
        plot(t_time, s_follower, 'r-', 'LineWidth', 1.5, 'DisplayName', 'Follower');
        plot(t_time, s_leader,   'g-', 'LineWidth', 1.5, 'DisplayName', 'Leader');
    end
    xlabel('Time [s]');
    ylabel('Position [m]');
    title("s(t) (car\_" + numer + ") " + info);
    legend("Follower", "Leader")
    
    % v(t)
    figure(2); hold on; grid on;
    plot(t_time, v_follower, 'r-');
    plot(t_time, v_leader,   'g-');
    xlabel('Time [s]');
    ylabel('Speed [m/s]');
    title("v(t) (car\_" + numer + ") " + info);
    legend("Follower", "Leader")
    
    % a(t)
    figure(3); hold on; grid on;
    plot(t_time, a_follower, 'r-');
    plot(t_time, a_leader,   'g-');
    xlabel('Time [s]');
    ylabel('Acceleration [m/s^2]');
    title("a(t) (car\_" + numer + ") " + info);
    legend("Follower", "Leader")

end

function f = get_spline(t, s, smooth_param)
    if isempty(smooth_param)
        f = fit(t, s, 'smoothingspline');
        return;
    else
        f = fit(t, s, 'smoothingspline', 'SmoothingParam', smooth_param);
        return;
    end
end