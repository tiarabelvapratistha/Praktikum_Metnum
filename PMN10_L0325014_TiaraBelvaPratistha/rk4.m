% RK4

function [x, y] = rk4(f, x0, y0, h, n)
    x = zeros(n+1,1);
    y = zeros(n+1,1);
    x(1) = x0;
    y(1) = y0;

    for i = 1:n
        k1 = f(x(i),         y(i));
        k2 = f(x(i) + h/2,   y(i) + h*k1/2);
        k3 = f(x(i) + h/2,   y(i) + h*k2/2);
        k4 = f(x(i) + h,     y(i) + h*k3);
        y(i+1) = y(i) + (h/6) * (k1 + 2*k2 + 2*k3 + k4);
        x(i+1) = x(i) + h;
    end
end
