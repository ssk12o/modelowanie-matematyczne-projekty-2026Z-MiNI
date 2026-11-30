function [xf_sim, vf_sim] = runFollowerEuler(tvec, xf_meas, vf_meas, xl, vl, tau, mi, lambda, gamma, h)

    N = length(tvec);
    tauidx = max(0, round(tau / h));
    i0 = min(tauidx + 1, N);

    xf_sim = zeros(N, 1);
    vf_sim = zeros(N, 1);
    xf_sim(1:i0) = xf_meas(1:i0);
    vf_sim(1:i0) = max(vf_meas(1:i0), 0);

    for k = i0:N - 1
        k_del = k - tauidx;
        vf_now = max(vf_sim(k), 0);
        dx_del = max(xl(k_del) - xf_sim(k_del), 0.01);
        dv_del = vl(k_del) - vf_sim(k_del);

        aF = gamma * (vf_now^mi) * dv_del / (dx_del^lambda);
        if ~isfinite(aF) || abs(aF) > 100
            xf_sim((k + 1):end) = NaN;
            vf_sim((k + 1):end) = NaN;
            return
        end

        xf_sim(k + 1) = xf_sim(k) + h * vf_sim(k);
        vf_sim(k + 1) = max(vf_sim(k) + h * aF, 0);
    end

end
