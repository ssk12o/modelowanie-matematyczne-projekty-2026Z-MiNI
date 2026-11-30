function y = euler(f, tvec, yvec, h, i0)
    % EULER Rozwiązywanie równania metodą eulera
    %   Składnia
    %       y = euler(f, tvec, yvec, h, i0, y0)
    %
    %   Argumenty wejściowe
    %       f - funkcja postaci y' = f(t, y_prev, i, tvec, yvec), gdzie
    %           t - punkt czasu
    %           y_prev - pionowy wektor argumentów
    %           i - indeks, dla którego t = tvec(i)
    %           tvec - wartości czasu, dla których obliczane jest równanie
    %           yvec - historia wartości zmiennych w punktach
    %                  odpowiadających t vec
    %           y' - pionowy wektor pochodnych w punkcie czasu t
    %       tvec - wektor punktów czasu, dla których równanie ma zostać
    %              rozwiązane
    %       yvec - wektor wartości odpowiadających tvec, który powinien zostać
    %              wypełniony wartościami znanymi przed tvec(i)
    %       h - rozmiar kroku
    %       t - punkt czasu
    %       i0 - indeks startowy w tvec
    %
    %   Argumenty wyjściowe
    %       y - wartości w punktach odpowiadających tvec

    for j = i0 + 1:length(tvec)
        y_prev = yvec(:, j - 1);
        t_prev = tvec(j - 1);

        yvec(:, j) = y_prev + euler_step( ...
                                         f, h, t_prev, y_prev, j, tvec, yvec ...
                                        );
    end

    y = yvec;
end
