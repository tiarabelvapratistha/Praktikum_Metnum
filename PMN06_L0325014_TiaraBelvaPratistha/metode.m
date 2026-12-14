 % penanda script file (wajib di Octave agar boleh berisi function)

% ================= DATA =================
A = [ 5  -1  -1   0   0;
     -1   5  -1  -1   0;
     -1  -1   4  -1  -1;
      0   0   1   4  -2;
      0   1  -1   1   4 ];
b = [-1; 2; 6; 2; -1];

tol     = 0.001;   % toleransi iterasi (Jacobi & Seidel)
maxIter = 20;      % batas iterasi (Jacobi & Seidel)

% ================= FUNCTION METODE =================

% ---------- Eliminasi Gauss (pivoting parsial) ----------
function [x, t] = metode_gauss(A, b)
    t0 = tic;
    n  = length(b);
    Ab = [A b];

    % eliminasi maju
    for k = 1:n-1
        [~, p] = max(abs(Ab(k:n, k)));
        p = p + k - 1;
        if p ~= k
            Ab([k p], :) = Ab([p k], :);
        end
        for i = k+1:n
            f = Ab(i,k) / Ab(k,k);
            Ab(i, k:n+1) = Ab(i, k:n+1) - f * Ab(k, k:n+1);
        end
    end

    % substitusi mundur
    x = zeros(n,1);
    for i = n:-1:1
        x(i) = (Ab(i,n+1) - Ab(i,i+1:n) * x(i+1:n)) / Ab(i,i);
    end
    t = toc(t0);
end

% ---------- Eliminasi Gauss-Jordan (pivoting parsial) ----------
function [x, t] = metode_gauss_jordan(A, b)
    t0 = tic;
    n  = length(b);
    Ab = [A b];

    for k = 1:n
        [~, p] = max(abs(Ab(k:n, k)));
        p = p + k - 1;
        if p ~= k
            Ab([k p], :) = Ab([p k], :);
        end
        Ab(k,:) = Ab(k,:) / Ab(k,k);        % diagonal jadi 1
        for i = 1:n
            if i ~= k
                Ab(i,:) = Ab(i,:) - Ab(i,k) * Ab(k,:);   % nolkan kolom k
            end
        end
    end

    x = Ab(:, n+1);
    t = toc(t0);
end

% ---------- Dekomposisi LU (Doolittle, pivoting parsial: P*A = L*U) ----------
function [x, t] = metode_lu(A, b)
    t0 = tic;
    n  = length(b);
    L  = eye(n);
    U  = A;
    P  = eye(n);

    % dekomposisi: P*A = L*U
    for k = 1:n-1
        [~, p] = max(abs(U(k:n, k)));
        p = p + k - 1;
        if p ~= k
            U([k p], :) = U([p k], :);
            P([k p], :) = P([p k], :);
            if k > 1
                L([k p], 1:k-1) = L([p k], 1:k-1);
            end
        end
        for i = k+1:n
            L(i,k) = U(i,k) / U(k,k);
            U(i, k:n) = U(i, k:n) - L(i,k) * U(k, k:n);
        end
    end

    % substitusi maju: L*y = P*b
    Pb = P * b;
    y  = zeros(n,1);
    for i = 1:n
        y(i) = Pb(i) - L(i, 1:i-1) * y(1:i-1);
    end

    % substitusi mundur: U*x = y
    x = zeros(n,1);
    for i = n:-1:1
        x(i) = (y(i) - U(i, i+1:n) * x(i+1:n)) / U(i,i);
    end
    t = toc(t0);
end

% ---------- Iterasi Jacobi ----------
function [x, t, iter] = metode_jacobi(A, b, tol, maxIter)
    t0 = tic;
    n  = length(b);
    x  = zeros(n,1);

    for iter = 1:maxIter
        xBaru = zeros(n,1);
        for i = 1:n
            jumlah = 0;
            for j = 1:n
                if j ~= i
                    jumlah = jumlah + A(i,j) * x(j);   % pakai x LAMA
                end
            end
            xBaru(i) = (b(i) - jumlah) / A(i,i);
        end
        err = max(abs(xBaru - x));
        x = xBaru;
        if err < tol
            break;
        end
    end
    t = toc(t0);
end

% ---------- Iterasi Gauss-Seidel ----------
function [x, t, iter] = metode_seidel(A, b, tol, maxIter)
    t0 = tic;
    n  = length(b);
    x  = zeros(n,1);

    for iter = 1:maxIter
        xLama = x;
        for i = 1:n
            jumlah = 0;
            for j = 1:n
                if j ~= i
                    jumlah = jumlah + A(i,j) * x(j);   % x(j<i) sudah BARU
                end
            end
            x(i) = (b(i) - jumlah) / A(i,i);
        end
        err = max(abs(x - xLama));
        if err < tol
            break;
        end
    end
    t = toc(t0);
end





