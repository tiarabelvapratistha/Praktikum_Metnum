clear; clc;

metode;   % memuat A, b, tol, maxIter, dan semua function

% ---------- Hitung dengan tiap metode ----------
[xG,  tG]        = metode_gauss(A, b);
[xGJ, tGJ]       = metode_gauss_jordan(A, b);
[xLU, tLU]       = metode_lu(A, b);
[xJ,  tJ,  iJ]   = metode_jacobi(A, b, tol, maxIter);
[xS,  tS,  iS]   = metode_seidel(A, b, tol, maxIter);

% ---------- Galat = |gauss - hasil metode| ----------
galatJ  = abs(xG - xJ);
galatS  = abs(xG - xS);


% ---------- Tampilkan solusi ----------
fprintf('--------- HASIL ---------\n');
fprintf('Solusi metode Gauss (langsung):\n');
fprintf('%11.6f\n', xG);
fprintf('Solusi metode Gauss-Jordan:\n');
fprintf('%11.6f\n', xGJ);
fprintf('Solusi metode Dekomposisi LU:\n');
fprintf('%11.6f\n', xLU);
fprintf('Solusi metode Jacobi:\n');
fprintf('%11.6f\n', xJ);
fprintf('Solusi metode Gauss-Seidel:\n');
fprintf('%11.6f\n', xS);

% ---------- Tampilkan galat ----------
fprintf('\n--------- GALAT ---------\n');
fprintf('Galat metode Jacobi:\n');
fprintf('%11.6f\n', galatJ);
fprintf('Galat metode Gauss-Seidel:\n');
fprintf('%11.6f\n', galatS);

% ---------- Tampilkan waktu komputasi ----------
fprintf('\n--------- WAKTU KOMPUTASI ---------\n');
fprintf('Gauss (langsung) : %.6f detik\n', tG);
fprintf('Gauss-Jordan     : %.6f detik\n', tGJ);
fprintf('Dekomposisi LU   : %.6f detik\n', tLU);
fprintf('Jacobi           : %.6f detik (%d iterasi)\n', tJ, iJ);
fprintf('Gauss-Seidel     : %.6f detik (%d iterasi)\n', tS, iS);
