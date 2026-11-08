% EULER

function [x, y] = euler(f, x0, y0, h, n)
    x = zeros(n+1,1);
    y = zeros(n+1,1);
    x(1) = x0;
    y(1) = y0;

    for i = 1:n
        y(i+1) = y(i) + h * f(x(i), y(i));
        x(i+1) = x(i) + h;
    end
end
