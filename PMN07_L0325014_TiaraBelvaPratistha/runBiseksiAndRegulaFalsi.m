clc clear

tol = 0.0001;
max_iter = 20;

f1 = @(x) 3*x.^3-5*x.^2;
f2 = @(x) e.^x-x.^2;
f3 = @(x) log(x+2)+2*x-3;

fprintf('----Biseksi----\n');
akarbiseksi1 = biseksi(f1, 1, 2, max_iter, tol);
fprintf('Akar f1 = %.6f\n', akarbiseksi1);

akarbiseksi2 = biseksi(f2, -1, 0, max_iter, tol);
fprintf('Akar f2 = %.6f\n', akarbiseksi2);

akarbiseksi3 = biseksi(f3, 0, 2, max_iter, tol);
fprintf('Akar f3 = %.6f\n', akarbiseksi3);

fprintf('\n----Regula Falsi----\n');
akarRegulaFalsi1 = regulaFalsi(f1, 1, 2, max_iter, tol);
fprintf('Akar f1 = %.6f\n', akarRegulaFalsi1);

akarRegulaFalsi2 = regulaFalsi(f2, -1, 0, max_iter, tol);
fprintf('Akar f2 = %.6f\n', akarRegulaFalsi2);

akarRegulaFalsi3 = regulaFalsi(f3, 0, 2, max_iter, tol);
fprintf('Akar f3 = %.6f\n', akarRegulaFalsi3);




