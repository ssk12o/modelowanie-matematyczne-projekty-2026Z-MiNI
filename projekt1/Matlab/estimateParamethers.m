function [gamma, mi, lambda, tau, min_err_per_step, t_estimated, s_estimated, v_estimated] = estimateParamethers(numer, h, fit_parameter)
    % funkcja otwiera car_XX.csv i estymuje parametry
    % (tau, mi, lambda, gamma) minimalizując getSimulationErrorVal
    % opcjonalnie można wrzucić h i fit_parameter do splinea wygładzania
    tic;

    if nargin < 1
        numer = "04";
    end
    if nargin < 2
        h = 0.02;
    end
    if nargin < 3
        fit_parameter = 0.9;
    end

    rm = readmatrix("../Dane/car_" + numer + ".csv");
    t_org = rm(:, 1);
    t_org = t_org - t_org(1);
    s_follower_org = rm(:, 2);
    s_leader_org   = rm(:, 3);

    tvec = (0:h:t_org(end))';
    [~, xf_meas, vf_meas] = getSmoothedSV(t_org, s_follower_org, tvec, fit_parameter);
    [~, xl,      vl]      = getSmoothedSV(t_org, s_leader_org,   tvec, fit_parameter);

    tau_max = min(3.5, 0.25 * tvec(end));
    i_eval  = min(round(tau_max / h) + 1, floor(0.5 * length(tvec)));

    error_func = @(parametry) guarded_errorro(parametry, tvec, xf_meas, vf_meas, xl, vl, h, tau_max, i_eval);

    tau_war    = linspace(min(0.2, 0.5 * tau_max), min(2.5, 0.85 * tau_max), 5);
    mi_war     = linspace(0.0, 2.0, 5);
    lambda_war = linspace(0.0, 2.5, 5);
    gamma_war  = [0.05, 0.2, 0.5, 1.0, 3.0, 10.0];

    min_est_err = inf;
    best_grid_p = [min(1.0, 0.7 * tau_max), 1.0, 1.0, 1.0];

    for a = 1:length(tau_war)
        for b = 1:length(mi_war)
            for c = 1:length(lambda_war)
                for d = 1:length(gamma_war)
                    p = [tau_war(a), mi_war(b), lambda_war(c), gamma_war(d)];
                    err = error_func(p);
                    if err < min_est_err
                        min_est_err = err;
                        best_grid_p = p;
                    end
                end
            end
        end
    end

    opts = optimset('Display', 'off', 'MaxFunEvals', 1600);
    [best_p, min_err] = fminsearch(error_func, best_grid_p, opts);

    if min_est_err < min_err
        min_err = min_est_err;
        best_p  = best_grid_p;
    end

    tau    = best_p(1);
    mi     = best_p(2);
    lambda = best_p(3);
    gamma  = best_p(4);

    [s_estimated, v_estimated] = runFollowerEuler(tvec, xf_meas, vf_meas, xl, vl, tau, mi, lambda, gamma, h);
    t_estimated = tvec;

    min_err_per_step = min_err / length(tvec);

    % % TODO: zakomentować to potem
    % time = toc;
    % fprintf('car_%s -> [tau=%.3f, mi=%.3f, lambda=%.3f, gamma=%.6f] \t| błąd=%.4f m | bnp=%.04f m| czas %4f\n', numer, tau, mi, lambda, gamma, min_err, min_err / length(tvec), time);
end

function err = guarded_errorro(p, tvec, xf_meas, vf_meas, xl, vl, h, tau_max, i_eval)
    tau = p(1);
    mi = p(2);
    lambda = p(3);
    gamma = p(4);

    if tau < h || tau > tau_max || mi < 0 || mi > 50 || lambda < 0 || lambda > 50 || gamma <= 0 || gamma > 50
        err = 21e9;
        return
    end

    [xf_sim, ~] = runFollowerEuler(tvec, xf_meas, vf_meas, xl, vl, tau, mi, lambda, gamma, h);

    err = sqrt(mean((xf_sim(i_eval:end) - xf_meas(i_eval:end)).^2));

    if ~isfinite(err) || ~isreal(err)
        err = 21e9;
    end
end
