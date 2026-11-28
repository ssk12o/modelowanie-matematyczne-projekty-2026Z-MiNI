function [aF] = calculateAf(xl, vl, xf, vf, tidx, tauidx, gamma, mi, lambda)
% funkcja oblicza przspieszenie na podstawie tablic predkosci i położeniń, 
% w indeksie(sach) tidx z przesunięciem tauidx (wynoszącym ilość tidx które cofa tau).
    aF = gamma .* vf(tidx).^(mi) .* ...
        (vl(tidx - tauidx) - vf(tidx - tauidx)) ./ ...
        (  xl(tidx - tauidx) - xf(tidx - tauidx)  ).^(lambda);
end
