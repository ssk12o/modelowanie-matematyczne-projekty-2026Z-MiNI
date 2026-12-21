function rownanie = rownanie_a(t, y)
    x = y(1);
    yy = y(2);
    z = y(3);

    dx = 12 - 3 * x - 4 * x * yy + 2 * x * z;
    dy = 13 - 2 * yy + 4 * x * yy - 4 * yy * z;
    dz = 15 + z - 5 * x * z + 2 * yy * z;

    rownanie = [dx; dy; dz];
end
