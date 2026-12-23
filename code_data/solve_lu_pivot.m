% function x = solve_lu_pivot(A, b)
%
% Los het lineaire stelsel A*x = b op via Gauss-eliminatie met
% optimale pivotering (gauss2) en achterwaartse substitutie.
%
% Input:
%   A           vierkante, inverteerbare coëfficiëntenmatrix [n x n]
%   b           rechterlid van het stelsel, vector [n x 1]
% Output:
%   x           oplossing van het stelsel A*x = b, vector [n x 1]
function [x] = solve_lu_pivot(A, b)
G = gauss2([A,b]);
U = triu(G(:, 1:end-2));     % bovendriehoeksmatrix U
c = G(:, end-1);             % b = L\(P*b)
x = U \ c;                   % achterwaarste substitutie
end