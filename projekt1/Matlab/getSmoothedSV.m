function [t_vals, s_vals, v_vals] = getSmoothedSV(t_org, s_org, t_vals, fit_parameter)
    % funkcja otrzymuje pozycje s_org w chwilach t_org i
    % za pomocą odszumiania fit z smoothing spline oblicza
    % s_vals i v_vals w chwilach czasu t_vals.
    % dodatkowo pobiera fit_parameter wykożystywanayt w fit.

    f_car = get_spline(t_org, s_org, fit_parameter);

    s_vals = f_car(t_vals);
    [v_vals, ~] = differentiate(f_car, t_vals);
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
