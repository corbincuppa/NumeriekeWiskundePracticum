function [x] = solve_lu(A, b)
%SOLVE_LU 
% Los het stelsel Ax = b op adhv LU-ontbinding via triviale
%   pivotering.
% Input:
%   A               de matrix A
%   b               de matrix b
%
% Output:
%   x               de oplossing van het stelse Ax = b via
%                       triviale pivotering

arguments (Input)
    A
    b
end

arguments (Output)
    x
end

G = gauss1([A,b]);
x = asubst(G);
end