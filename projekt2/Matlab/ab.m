function [t, y] = ab(f, y0, h, T)
    t = 0:h:T;
    N = length(t);
    y = zeros(length(y0), N);

    y(:, 1) = y0;

    % Euler na start
    y(:, 2) = y(:, 1) + h * f(t(1), y(:, 1));

    % rozwiazanie wlasciwe
    for n = 3:N
        f_n1 = f(t(n - 1), y(:, n - 1));
        f_n2 = f(t(n - 2), y(:, n - 2));
        y(:, n) = y(:, n - 1) + (h / 2) * (3 * f_n1 - f_n2);
    end
end
