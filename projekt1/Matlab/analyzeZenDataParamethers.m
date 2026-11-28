function [] = analyzeZenDataParamethers()
    % funkcja będzie służyć do analizy danych parametrów z pakietu zen

    % ilosc aut
    n = 32;
    gamma = zeros(n, 1);
    mu = zeros(n, 1);
    lambda = zeros(n, 1);
    tau = zeros(n, 1);
    error_val = zeros(n, 1);

    for k = 1:n
        nrAuta = sprintf("%02d", k);
        [gamma(k), mu(k), lambda(k), tau(k), error_val(k)] = estimateParamethers(nrAuta);
    end

    srednie = [mean(gamma); mean(mu); mean(lambda); mean(tau)];
    mediany = [median(gamma); median(mu); median(lambda); median(tau)];

    % no i generalnie trzeba coś z tym zrobić
end
