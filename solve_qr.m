function [x] = solve_qr(A, b)
%SOLVE_QR 
% Los het stelsel Ax = b op a.d.h.v. QR-ontbinding met de ingebouwde
% commando qr().
% Input:
%   A               de matrix A
%   b               de matrix b
%
% Output:
%   x               de oplossing van het stelse Ax = b via
%                       QR-factorisatie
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