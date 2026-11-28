function [] = analyzeZenDataParamethers()
    % funkcja będzie służyć do analizy danych parametrów z pakietu zen

    % ilosc aut
    n = 32;
    gamma = zeros(n, 1);
    mu = zeros(n, 1);
    lambda = zeros(n, 1);
    tau = zeros(n, 1);

    for k = 1:n
        [gamma(k), mu(k), lambda(k), tau(k)] = estimateParamethers(nrAuta);
    end

    srednie = [mean(gamma); mean(mu); mean(lambda); mean(tau)];
    mediany = [median(gamma); median(mu); median(lambda); median(tau)];

    % no i generalnie trzeba coś z tym zrobić
end
