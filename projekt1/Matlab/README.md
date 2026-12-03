# Symulacje aut

## Użyteczne funkcje

Wykaz plików w directory.

### Skrypty do włączenia i obserwacji wyników

- `./showSpeedsParam.m` -- pokazuje wpływ wartości parametrów smoothing spline
- `./plotSimulationResults.m` -- pokazuje graficznie wyniki symulacji ruchu auta
- `./plotSpeeds.m` -- pokazuje s v a (t) i spline dla danych auta
- `./analyzeZenDataParamethers.m` -- nazwa sugeruje

### Funkcje obliczeniowe

- `./estimateParamethers.m` -- funkcja po otrzymaniu numeru auta zwraca wszysko łącznie z wynikami symulacji:

```matlab
function [gamma, mi, lambda, tau, min_err_per_step, t_estimated, s_estimated, v_estimated] = estimateParamethers(numer, h, fit_parameter)
```
