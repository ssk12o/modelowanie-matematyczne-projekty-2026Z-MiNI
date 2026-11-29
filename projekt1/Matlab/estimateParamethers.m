function [gamma, mi, lambda, tau, min_err] = estimateParamethers(numer, h, fit_parameter)
% funkcja otwiera car_XX.csv i estymuje parametry
% (tau, mi, lambda, gamma) minimalizując getSimulationErrorVal
% opcjonalnie można wrzucić h i fit_parameter do splinea wygładzania

    if nargin < 1 
        numer = "04"; 
    end
    if nargin < 2 
        h = 0.01; end
    if nargin < 3 
        fit_parameter = 0.85;
    end

    rm = readmatrix("../Dane/car_" + numer + ".csv");
    t_org = rm(:,1);
    s_follower_org = rm(:, 2);
    s_leader_org   = rm(:, 3);

    tau_max = min(3.5, 0.25 * (t_org(end) - t_org(1)));

    error_func = @(parametry) guarded_errorro(parametry, s_follower_org, s_leader_org, t_org, h, fit_parameter, tau_max);

    % [tau, mi, lambda, gamma]
    % trzeba ogarnąć jakiś lepszy sposób generowania ale poki co git chyba
    starts = [
        1.0, 1.0, 1.0, 1.0;
        0.6, 0.5, 1.0, 0.5;
        1.5, 1.2, 1.0, 2.0
    ];

    opts = optimset('Display', 'off', 'MaxFunEvals', 300);
    best_p = starts(1, :);
    min_err = inf;

    for k = 1:size(starts, 1)
        fprintf("estimating %i\n", k);
        [p_opt, err] = fminsearch(error_func, starts(k, :), opts);
        if err < min_err
            min_err = err;
            best_p = p_opt;
        end
    end

    tau = best_p(1);
    mi = best_p(2);
    lambda = best_p(3);
    gamma = best_p(4);

    % TODO: zakomentować to potem
    fprintf('car_%s -> [tau=%.3f, mi=%.3f, lambda=%.3f, gamma=%.3f] | błąð=%.4f m\n', numer, tau, mi, lambda, gamma, min_err);
end

function err = guarded_errorro(p, s_f, s_l, t_org, h, fit_parameter, tau_max)
    tau = p(1); mi = p(2); lambda = p(3); gamma = p(4);
    if tau < h || tau > tau_max || mi < 0 || mi > 50 || lambda < 0 || lambda > 50 || gamma <= 0 || gamma > 50
        err = 2137e9;
        return;
    end
    err = getSimulationErrorVal(s_f, s_l, t_org, tau, mi, lambda, gamma, h, fit_parameter);
    if ~isfinite(err) || ~isreal(err)
        err = 2137e9;
    end
end
