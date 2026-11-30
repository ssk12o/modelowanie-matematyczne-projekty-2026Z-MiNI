function y = euler_step(f, h, t, y_prev, i, tvec, yvec)
    % EULER_STEP Krok metodą eulera
    %   Składnia
    %       y = euler_step(f, h, t, y_prev, i, tvec, yvec)
    %
    %   Argumenty wejściowe
    %       f - funkcja postaci jak euler
    %       h - rozmiar kroku
    %       t - punkt czasu
    %       y_prev - wektor pionowy zmiennych
    %       i - indeks, dla którego t = tvec(i)
    %       tvec - wartości czasu, dla których obliczane jest równanie
    %       yvec - historia wartości zmiennych w punktach odpowiadających t vec
    %
    %   Argumenty wyjściowe
    %       y - przesunięcie względem poprzednich wartości y_prev

    y = h * f(t, y_prev, i, tvec, yvec);
end
