function [tvec, xf_sim, vf_sim, xf_meas] = simulateFollower(s_follower_org, s_leader_org, t_org, tau, mi, lambda, gamma, h, fit_parameter)
    % funkcja oblicza zachowanie followera (x i v) na podstawie dostarczonych danych.
    % dodatkowo zwraca xf_meas meas aby usprawnić obliczenia
    %
    % po optymalizacji tak w sumie funkcja pomocnicza, można wywołąć do obliczeń pojedyńczych

    if nargin < 8
        h = 0.02;
    end
    if nargin < 9
        fit_parameter = 0.9;
    end

    t_org = t_org - t_org(1);
    tvec = (0:h:t_org(end))';

    [~, xf_meas, vf_meas] = getSmoothedSV(t_org, s_follower_org, tvec, fit_parameter);
    [~, xl, vl]           = getSmoothedSV(t_org, s_leader_org,   tvec, fit_parameter);

    [xf_sim, vf_sim] = runFollowerEuler(tvec, xf_meas, vf_meas, xl, vl, tau, mi, lambda, gamma, h);

end
