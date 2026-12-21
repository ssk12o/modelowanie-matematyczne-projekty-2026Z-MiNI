function [t, y] = trapezy(f, y0, h, T)
    ilosc_iter = 100;
    t = 0:h:T;
    N = length(t);
    y = zeros(length(y0), N);

    y(:, 1) = y0;

    % startowy eulerooo
    y(:, 2) = y(:, 1) + h * f(t(1), y(:, 1));

    % metoda wlasciwa rozwiazania ukladu
    for n = 3:N
        f_n2 = f(t(n - 2), y(:, n - 2));

        % aproksymacjyjne wyznaczanie warotsci
        y_apro = y(:, n - 1);
        for k = 1:ilosc_iter
            y_predykcja = y(:, n - 2) - h * (f(t(n), y_apro) - f_n2);
            if norm(y_predykcja - y_apro) < 1e-10
                break
            end

            y_apro = y_predykcja;
        end

        y(:, n) = y_apro;
    end
end
