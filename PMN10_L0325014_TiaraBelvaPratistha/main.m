% MAIN

clear; clc;

% ===================== INPUT SOAL =====================
f  = @(x,y) (4*x.^3 - 2*x + 1) ./ (2 + y);   % dy/dx = f(x,y)
x0 = 0;                                      % x awal
y0 = 1;                                      % y(x0)
xn = 2;                                      % x akhir (y(2))
n  = 15;                                     % jumlah langkah

% ----- Hitung nilai eksak dari dy/dx = f(x, y)
eksak = @(x) -2 + sqrt(2*x.^4 - 2*x.^2 + 2*x + 9);

h = (xn - x0) / n;

% ----- Hitung dengan ketiga metode -----
[x, ye] = euler(f, x0, y0, h, n);
[~, yh] = heun(f, x0, y0, h, n);
[~, yr] = rk4(f, x0, y0, h, n);

ya = eksak(x);

% ----- Hitung dengan ketiga metode -----
[x, ye] = euler(f, x0, y0, h, n);
[~, yh] = heun(f, x0, y0, h, n);
[~, yr] = rk4(f, x0, y0, h, n);

ya = eksak(x);

% ----- Galat absolut -----
gE = abs(ya - ye);
gH = abs(ya - yh);
gR = abs(ya - yr);

% ----- Galat relatif (%) -----
rE = gE ./ abs(ya) * 100;
rH = gH ./ abs(ya) * 100;
rR = gR ./ abs(ya) * 100;

% ----- Tabel nilai y -----
fprintf('h = %g, jumlah langkah n = %d\n', h, n);
fprintf('\n===== Nilai y di tiap x =====\n');
fprintf('%-4s %-8s %-14s %-14s %-14s %-14s\n', 'i', 'x', 'Eksak', 'Euler', 'Heun', 'RK4');
for i = 1:n+1
    fprintf('%-4d %-8.4f %-14.8f %-14.8f %-14.8f %-14.8f\n', ...
        i-1, x(i), ya(i), ye(i), yh(i), yr(i));
end

% ----- Tabel galat absolut -----
fprintf('\n===== Galat absolut di tiap x =====\n');
fprintf('%-4s %-8s %-16s %-16s %-16s\n', 'i', 'x', 'Euler', 'Heun', 'RK4');
for i = 1:n+1
    fprintf('%-4d %-8.4f %-16.10f %-16.10f %-16.10f\n', ...
        i-1, x(i), gE(i), gH(i), gR(i));
end

% ----- Tabel galat relatif -----
fprintf('\n===== Galat relatif (%%) di tiap x =====\n');
fprintf('%-4s %-8s %-16s %-16s %-16s\n', 'i', 'x', 'Euler', 'Heun', 'RK4');
for i = 1:n+1
    fprintf('%-4d %-8.4f %-16.10f %-16.10f %-16.10f\n', ...
        i-1, x(i), rE(i), rH(i), rR(i));
end

% ----- Perbandingan akhir -----
fprintf('\n===== Perbandingan metode di x = %g =====\n', x(end));
fprintf('Nilai eksak = %.10f\n\n', ya(end));
fprintf('%-8s %-16s %-18s %-18s\n', 'Metode', 'y hampiran', 'Galat absolut', 'Galat relatif (%)');
fprintf('%-8s %-16.10f %-18.10f %-18.10f\n', 'Euler', ye(end), gE(end), rE(end));
fprintf('%-8s %-16.10f %-18.10f %-18.10f\n', 'Heun',  yh(end), gH(end), rH(end));
fprintf('%-8s %-16.10f %-18.10f %-18.10f\n', 'RK4',   yr(end), gR(end), rR(end));

