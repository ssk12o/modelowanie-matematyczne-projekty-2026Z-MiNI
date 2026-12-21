function rownanie = rownanie_b(t, y)
    x = y(1);
    yy = y(2);
    z = y(3);

    dx = x - (1 / 50) * x * yy;
    dy = -yy + (1 / 25) * x * yy - (1 / 50) * yy * z;
    dz = -z + (1 / 50) * yy * z;

    rownanie = [dx; dy; dz];
end
