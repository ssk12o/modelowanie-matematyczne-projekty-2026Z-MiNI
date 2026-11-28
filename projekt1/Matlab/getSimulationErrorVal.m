function [error_val] = getSimulationErrorVal(s_follower_org, s_leader_org, t_org, tau, mi, lambda, gamma, h, fit_parameter)
    % funkcja zwraca wielkość błędu średniokwadratowego dla symulacji o podanych parametrach

    if nargin < 8 
        h = 0.01; 
    end

    if nargin < 9
        fit_parameter = 0.85; 
    end


    [~, xf_sim, ~, xf_meas] = simulateFollower(s_follower_org, s_leader_org, t_org, tau, mi, lambda, gamma, h, fit_parameter);

    tauidx = max(0, round(tau / h));
    i0 = tauidx + 1;

    error_val = sqrt(mean((xf_sim(i0:end) - xf_meas(i0:end)).^2));
end
