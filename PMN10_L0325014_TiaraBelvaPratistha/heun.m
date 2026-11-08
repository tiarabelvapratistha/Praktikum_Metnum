% HEUN

function [x, y] = heun(f, x0, y0, h, n)
    x = zeros(n+1,1);
    y = zeros(n+1,1);
    x(1) = x0;
    y(1) = y0;

    for i = 1:n
        k1 = f(x(i), y(i));
        yp = y(i) + h * k1;
        k2 = f(x(i) + h, yp);
        y(i+1) = y(i) + (h/2) * (k1 + k2);
        x(i+1) = x(i) + h;
    end
end
