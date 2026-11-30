function y = car_model_eq(t_n, y_n, i, tvec, yvec, ...
    tau, mi, lambda, gamma, t_leader, x_leader, v_leader)
%CAR_MODEL_EQ Summary of this function goes here
%   Detailed explanation goes here

v = y_n(2);
x_l = function_from_array(t_n - tau, ...
                          t_leader, x_leader, 1, length(t_leader));
v_l = function_from_array(t_n - tau, ...
                          t_leader, v_leader, 1, length(t_leader));

xv_delayed = function_from_array(t_n - tau, ...
                                tvec, yvec, 1, i);

a = gamma * v .^ mi * (v_l - xv_delayed(2)) / ...
                      ((x_l - xv_delayed(1)) ^ lambda);

y = [
    v; % dx/dt = v
    a; % dv/dt = a
    ];

end