function [] = analyzeZenDataParamethers()
    % funkcja będzie służyć do analizy danych parametrów z pakietu zen

    % ilosc aut
    n = 33;
    gamma = zeros(n, 1);
    mu = zeros(n, 1);
    lambda = zeros(n, 1);
    tau = zeros(n, 1);
    error_val = zeros(n, 1);

    for k = 1:n
        nrAuta = sprintf("%02d", k);
        [gamma(k), mu(k), lambda(k), tau(k), error_val(k)] = estimateParamethers(nrAuta);
    end

    ok = error_val < 1e3;
    fprintf('Dobre wyniki dla: %d z %d\n', sum(ok), n);

    P = [gamma(ok), mu(ok), lambda(ok), tau(ok)];
    nazwy = ["gamma", "mu", "lambda", "tau"];

    fprintf('%8s | %8s | %8s | %8s | %8s | %8s | %8s | %8s \n', '/', 'Mediana', 'Średnia', 'Q25', 'Q75', 'Odchy', 'Min', 'Max');

    for j = 1:4
        col = P(:, j);
        q1 = kwantyl(col, 0.25);
        q3 = kwantyl(col, 0.75);
        fprintf('%-8s | %8.3f | %8.3f | %8.3f | %8.3f | %8.3f | %8.3f | %8.3f\n', ...
                nazwy(j), median(col), mean(col), q1, q3, std(col), min(col), max(col));
    end

    fprintf('\nBłąd na krok dla każdej próby: mediana = %.3f m, średnia = %.3f m\n', median(error_val(ok)), mean(error_val(ok)));
    
    tytuly = {'\gamma', '\mu', '\lambda', '\tau'};
    osie_y = {'\gamma', '\mu', '\lambda', '\tau [s]'};

    figure;
    for j = 1:4
        subplot(2, 2, j);
        boxchart(P(:, j));
        grid on;
        xticks([]);                  % ukrywa zbędną jedynkę na osi X
        ylabel(osie_y{j});
        title(tytuly{j});
        set(gca, 'FontSize', 12);    % czytelna czcionka pod sprawozdanie
    end

end

function q = kwantyl(x, p)
    xs = sort(x(:));
    pos = 1 + (numel(xs) - 1) * p;
    i0 = floor(pos);
    i1 = ceil(pos);
    q = xs(i0) + (pos - i0) * (xs(i1) - xs(i0));
end
