% function x = kkb_normaalvgl(x,y, n)
%
% Bepaal de kleinstekwadratenbenadering van graad n voor een 
% dataset (x_i, y_i) door het oplossen van de 
% normaalvergelijkingen.
%
% Input:
%   x         x-coördinaten van de datapunten, vector [m x 1] of
%             [1 x m]
%   y         y-coördinaten van de datapunten, vector [m x 1] of
%             [1 x m]
%   n         graad van de benaderende veelterm (n < m)
% Output:
%   x         coëfficiënten van de veelterm in dalende machten, 
%             vector [1 x (n+1)]
function x = kkb_normaalvgl(x,y, n)
x = x(:);
y = y(:);
A = zeros(length(x), n+1);

for i = 0:n
    A(:, i+1) = x.^i;   
end

M = A' * A;
r = A' * y;

R = chol(M);

G = [R', r];
z = vsubst(G);

F = [R, z];
x = asubst(F);

x = flip(x).';
end