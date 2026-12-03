function [x] = solve_qr(A, b)
%SOLVE_QE Summary of this function goes here
%   Detailed explanation goes here
arguments (Input)
    A
    b
end

arguments (Output)
    x
end

[Q, R] = qr(A, 0);
y = Q' * b;
x = asubst([R, y]);
end