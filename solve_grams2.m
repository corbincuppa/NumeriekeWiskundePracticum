function [x] = solve_grams2(A,b)
%SOLVE_GRAMS2 
% Los het stelsel Ax = b op door QR-ontbinding toe te passen.
%   De QR ontbinding wordt hier via de grams2 algoritme gevonden.
% Input:
%   A               de matrix van het stelsel, matrix [n x n]
%
% Output:
%   x               de oplossing via Rx = Q^* b
arguments (Input)
    A
    b
end

arguments (Output)
    x
end

[Q, R] = grams2(A);
y = Q' * b;
x = asubst([R, y]);
end