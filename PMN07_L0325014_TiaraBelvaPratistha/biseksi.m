function c = biseksi(f,a,b,n,tol)
    try
        % Menghitung nilai fungsi pada titik a dan b
        fa = f(a);
        fb = f(b);

        % Memeriksa syarat metode biseksi
        if fa*fb > 0
            error('tanda sama.');
        endif

        fprintf('\nIter\t\ta\t\tb\t\tfa\t\tfb\t\tc\t\tfc\n');

        % Iterasi metode biseksi
        for i = 1:n
            c = (a+b)/2;
            fc = f(c);

            % Menampilkan hasil iterasi
            fprintf('%d\t%.6f\t%.6f\t%.6f\t%.6f\t%.6f\t%.6f\n', ...
                i,a,b,fa,fb,c,fc);

            % Memeriksa akar dan toleransi
            if fc == 0 || abs(b-a)/2 <= tol
                return;
            endif

            % Menentukan interval baru
            if fa*fc < 0
                b = c;
                fb = fc;
            else
                a = c;
                fa = fc;
            endif
        endfor

    catch err
        fprintf('Biseksi gagal: %s\n', err.message);
        c = NaN;
    end_try_catch
end

