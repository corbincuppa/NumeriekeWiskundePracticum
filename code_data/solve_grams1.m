% function x = solve_grams1(A, b)
%
% Los het lineaire stelsel A*x = b op via de QR-factorisatie uit
% grams1: eerst y = Q'*b, daarna R*x = y.
%
% Input:
%   A           vierkante, inverteerbare coëfficiëntenmatrix [n x n]
%   b           rechterlid van het stelsel, vector [n x 1]
% Output:
%   x           oplossing van het stelsel A*x = b, vector [n x 1]
function [x] = solve_grams1(A, b)
[Q, R] = grams1(A);
%Rx = Q^* b
y = Q' * b;
x = R \ y;
end