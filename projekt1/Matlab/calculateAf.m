function [aF] = calculateAf(xl, vl, y_arr, tidx, tauidx, gamma, mi, lambda)
    % funkcja oblicza przspieszenie na podstawie tablic predkosci i położeniń,
    % ograniczone do punktu czasu z parametrami i przesunięciem
    %
    % po optymalizacji wsm nieużywana

    vf_now = max(y_arr(2, tidx), 0);
    dx_del = max(xl(tidx - tauidx) - y_arr(1, tidx - tauidx), 0.01);
    dv_del = vl(tidx - tauidx) - y_arr(2, tidx - tauidx);

    aF = gamma .* (vf_now.^mi) .* dv_del ./ (dx_del.^lambda);
end
