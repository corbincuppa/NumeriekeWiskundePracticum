function [x] = solve_lu_pivot(A, b)
%SOLVE_LU_PIVOT 
% Het stelsel Ax = b oplossen adhv LU-ontbinding via optimale pivotering.
% Input:
%   A               de matrix A
%   b               de matrix b
%
% Output:
%   x               de oplossing van het stelse Ax = b via
%                       optimale pivotering

arguments (Input)
    A
    b
end

arguments (Output)
    x
end

G = gauss2([A,b]);
x = asubst(G);
end