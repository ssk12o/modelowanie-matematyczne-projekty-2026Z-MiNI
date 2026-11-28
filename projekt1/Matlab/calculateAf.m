function [aF] = calculateAf(xl, vl, xf, vf, tidx, tauidx, gamma, mi, lambda)
% funkcja oblicza przspieszenie na podstawie tablic predkosci i położeniń, 
    vf_now = max(vf(tidx), 0);
    dx_del = max(xl(tidx - tauidx) - xf(tidx - tauidx), 0.01);
    dv_del = vl(tidx - tauidx) - vf(tidx - tauidx);

    aF = gamma .* (vf_now .^ mi) .* dv_del ./ (dx_del .^ lambda);
end
