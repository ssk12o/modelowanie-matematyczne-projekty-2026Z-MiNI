function y = function_from_array(t, tvec, yvec, i_start, i_end)
    % FUNCTION_FROM_ARRAY wyznaczanie wartości na podstawie tablic argumentów i
    % wartości
    %   Składnia
    %       y = function_from_array(t, tvec, yvec, i_start, i_end)
    %
    %   Argumenty wejściowe
    %       t - punkt czasu
    %       tvec - wektor argumentów
    %       yvec - wektor wartości
    %       i_start - indeks początkowy przeszukiwania tvec
    %       i_end - indeks końcowy przeszukiwania tvec
    %
    %   Argumenty wyjściowe
    %       y - przybliżenie wartości y w punkcie t na podstawie tvec i yvec

    while i_end - i_start > 1
        midpoint = floor((i_start + i_end) / 2);
        t_mid = tvec(midpoint);

        if t_mid > t
            i_end = midpoint;
        elseif t_mid < t
            i_start = midpoint;
        else
            y = yvec(:, midpoint);
            return
        end
    end

    if tvec(i_end) == t
        y = yvec(:, i_end);
        return
    end

    y = yvec(:, i_start);
end
