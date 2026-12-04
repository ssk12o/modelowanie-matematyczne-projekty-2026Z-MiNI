function [] = testSyntheticData()
    clc; close all;

    h = 0.02;
    t = (0:h:40)';

    aL = zeros(size(t));
    aL(t >= 5  & t <= 10) = -2;   % hamowanie o 10 m/s
    aL(t >= 12 & t <= 17) =  2;   % powrót do prędkości początkowej

    vL = 20 + cumtrapz(t, aL);    %magia funkcji bibliotecxznych
    xL = cumtrapz(t, vL);

    xf_hist = -30 + 20 * t;       % start 30 za liderem z prędkością 20 m/s
    vf_hist = 20 * ones(size(t));

    testy = [
        1.0, 1.0, 1.0, 1.0;   % car_34
        0.5, 0.5, 1.0, 0.8;   % car_35
        2.0, 1.0, 1.2, 1.5    % car_36
    ];

    for k = 1:size(testy, 1)
        g = testy(k, 1); 
        m = testy(k, 2); 
        l = testy(k, 3); 
        tau = testy(k, 4);

        [xf, ~] = runFollowerEuler(t, xf_hist, vf_hist, xL, vL, tau, m, l, g, h);

        numer = string(33 + k); 
        writematrix([t(1:5:end), xf(1:5:end), xL(1:5:end)], "../Dane/car_" + numer + ".csv");

        [g_e, m_e, l_e, tau_e, err_e] = estimateParamethers(numer);

        fprintf('car_%s | Oryginalne: [%.2f, %.2f, %.2f, %.2f] | Otrzymane: [%.2f, %.2f, %.2f, %.2f] | błąd=%.4f m\n', ...
            numer, g, m, l, tau, g_e, m_e, l_e, tau_e, err_e);

        close all;
        plotSimulationResults(numer);
        input("");
    end
end