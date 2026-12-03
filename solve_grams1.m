function [x] = solve_grams1(A, b)
% SOLVE_GRAMS1 
% Los het stelsel Ax = b op door QR-ontbinding toe te passen.
%   De QR ontbinding wordt hier via de grams1 algoritme gevonden.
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

[Q, R] = grams1(A);
%Rx = Q^* b
y = Q' * b;
x = asubst([R, y]);

end