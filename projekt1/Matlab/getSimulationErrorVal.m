function [error_val] = getSimulationErrorVal(s_follower_org, s_follower_org, t_org, tau, mi, lambda, gamma, h, fit_parameter)
    [~, xf_sim, ~] = simulateFollower(s_follower_org, s_follower_org, t_org, tau, mi, lambda, gamma, h, fit_parameter)
 
    tauidx =  round(tau / h);
    i0 = tauidx + 1;

    [~, xf_meas, ~] = getSmoothedSV(t_org, s_follower_org, tvec, fit_parameter);

    error_val = sqrt(mean((xf_sim(i0:end) - xf_meas(i0:end)).^2));
end

