# Dane są następujące układy równań różniczkowych zwyczajnych

- a:

$$
\begin{cases}
\displaystyle \frac{dx(t)}{dt} = 12 - 3x(t) - 4x(t)y(t) + 2x(t)z(t) \\[8pt]
\displaystyle \frac{dy(t)}{dt} = 13 - 2y(t) + 4x(t)y(t) - 4y(t)z(t) \\[8pt]
\displaystyle \frac{dz(t)}{dt} = 15 + z(t) - 5x(t)z(t) + 2y(t)z(t)
\end{cases}
$$

z warunkami początkowymi:

$$
x(0) = 8,\quad y(0) = 6,\quad z(0) = 3
$$

- b:

$$
\begin{cases}
\displaystyle \frac{dx(t)}{dt} = x(t) - \frac{1}{50}x(t)y(t) \\[8pt]
\displaystyle \frac{dy(t)}{dt} = -y(t) + \frac{1}{25}x(t)y(t) - \frac{1}{50}y(t)z(t) \\[8pt]
\displaystyle \frac{dz(t)}{dt} = -z(t) + \frac{1}{50}y(t)z(t)
\end{cases}
$$

z warunkami początkowymi:

$$
x(0) = 10,\quad y(0) = 50,\quad z(0) = 20
$$

# Zbadaj stabilność i dokładność rozwiązań URRZ uzyskanych za pomocą

- a) Metody Adamsa-Bashfortha rzędu 2 zdefiniowanej wzorem

$$
\mathbf{y}_n = \mathbf{y}_{n-1} - \frac{h}{2} \left[ 3\mathbf{f}(t_{n-1},\mathbf{y}_{n-1}) -\mathbf{f}(t_{n-2},\mathbf{y}_{n-2})
\right]
$$

- b) Dwukrokowej metody trapezów zdefiniowanej wzorem

$$
\mathbf{y}_n = \mathbf{y}_{n-2} - h \left[\mathbf{f}(t_n,\mathbf{y}_n)-\mathbf{f}(t_{n-2},\mathbf{y}_{n-2})\right]
$$

gdzie:

$$
\mathbf{y}_n = \begin{bmatrix} x(t_n) & y(t_n) & z(t_n)\end{bmatrix}^{T},
$$

a funkcja $\mathbf{f}(t_n,\mathbf{y}_n)$ określona jest przez URRZ:

$$
\left. \frac{d\mathbf{y}(t)}{dt} \right|_{t=t_n} = \mathbf{f}(t_n,\mathbf{y}_n).
$$
