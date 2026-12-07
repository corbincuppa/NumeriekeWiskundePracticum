% function x = solve_inv(A, b)
%
% Los het lineaire stelsel A*x = b op door de inverse van A te
% bepalen met de ingebouwde functie inv en die te 
% vermenigvuldigen met b.
%
% Input: 
%   A           vierkante, inverteerbare coëfficiëntenmatrix 
%               [n x n]
%   b           rechterlid van het stelsel, vector [n x 1]
% Output:
%   x           oplossing van het stelsel A*x = b, vector 
%               [n x 1]
function x = solve_inv(A, b)
inverse_A = inv(A);
x = inverse_A * b;
end