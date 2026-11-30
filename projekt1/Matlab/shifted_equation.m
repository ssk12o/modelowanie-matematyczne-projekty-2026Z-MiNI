function y = shifted_equation(t_n, ~, i, tvec, yvec, tau)
    y = function_from_array(t_n - tau, tvec, yvec, 1, i);
end
