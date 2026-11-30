function [error_val] = getSimulationErrorVal(s_follower_org, s_leader_org, t_org, tau, mi, lambda, gamma, h, fit_parameter)
    % funkcja zwraca wielkość błędu średniokwadratowego dla symulacji o podanych parametrach,
    % obliczając ją za pomocą simulateFollower
    %
    % obecnie po optymaolizacji funkcja pomocnicza, niewykożsytywana do obliczeń

    if nargin < 8
        h = 0.02;
    end

    if nargin < 9
        fit_parameter = 0.9;
    end

    [~, xf_sim, ~, xf_meas] = simulateFollower(s_follower_org, s_leader_org, t_org, tau, mi, lambda, gamma, h, fit_parameter);

    tauidx = max(0, round(tau / h));
    i0 = tauidx + 1;

    error_val = sqrt(mean((xf_sim(i0:end) - xf_meas(i0:end)).^2));
end
