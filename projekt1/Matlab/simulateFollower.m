function [tvec, xf_sim, vf_sim, xf_meas] = simulateFollower(s_follower_org, s_leader_org, t_org, tau, mi, lambda, gamma, h, fit_parameter)

    if nargin < 8 
        h= 0.01; 
    end
    if nargin < 9
        fit_parameter = 0.85;
    end

    tvec = (t_org(1) : h : t_org(end))';

    [~, xf_meas, vf_meas] = getSmoothedSV(t_org, s_follower_org, tvec, fit_parameter);
    [~, xl, vl] = getSmoothedSV(t_org, s_leader_org, tvec, fit_parameter);

    tauidx =  round(tau / h);
    i0 = tauidx + 1;

    yvec = zeros(2, length(tvec));
    yvec(1, 1:i0) = xf_meas(1:i0)';
    yvec(2, 1:i0) = vf_meas(1:i0)';

    f = @(t, y_prev, j, t_arr, y_arr) [ ...
        y_prev(2); ...
        calculateAf(xl, vl, y_arr(1, :), y_arr(2, :), j - 1, tauidx, gamma, mi, lambda) ...
    ];

    % potem w razie czego da się inną funkcję
    % albo zrobi wgl ifa w parametrach
    y_sol = euler(f, tvec', yvec, h, i0);

    xf_sim = y_sol(1, :)';
    vf_sim = y_sol(2, :)';

    % figure;
    % subplot(2, 1, 1); hold on; grid on;
    % plot(tvec, xl, 'g-', 'LineWidth', 1.2);
    % plot(tvec, xf_meas, 'b--', 'LineWidth', 1.2);
    % plot(tvec, xf_sim, 'r-', 'LineWidth', 1.5);
    % xlabel('Czas [s]'); ylabel('Położenie [m]');
    % title(sprintf('Położenie (RMSE_x = %.2f m)', rmse_x));
    % legend('Leader (pomiar)', 'Follower (pomiar)', 'Follower (Euler)', 'Location', 'best');
    %
    % subplot(2, 1, 2); hold on; grid on;
    % plot(tvec, vl, 'g-', 'LineWidth', 1.2);
    % plot(tvec, vf_meas, 'b--', 'LineWidth', 1.2);
    % plot(tvec, vf_sim, 'r-', 'LineWidth', 1.5);
    % xlabel('Czas [s]'); ylabel('Prędkość [m/s]');
    % title(sprintf('\\tau=%.2f, \\mu=%.2f, \\lambda=%.2f, \\gamma=%.2f', tau, mi, lambda, gamma));
    % legend('Leader (pomiar)', 'Follower (pomiar)', 'Follower (Euler)', 'Location', 'best');
end
