% function [Q, R] = grams1(A)
%
% Bepaal de QR-factorisatie van A met de gemodificeerde Gram-Schmidt
% (algoritme 1).
%
% Input:
%   A           matrix met lineair onafhankelijke kolommen [m x n]
% Output:
%   Q           matrix met orthonormale kolommen [m x n]
%   R           bovendriehoeksmatrix [n x n], zodat A = Q*R
function [Q, R] = grams1(A)
[m, n] = size(A);
Q = zeros(m, n);
R = zeros(n, n);

for j = 1:n
    v(:,j) = A(:,j);
end  

for i = 1:n 
    R(i, i) = norm(v(:,i), 2);
    Q(:,i) = v(:,i)/R(i, i);
    for j = i+1:n
        R(i, j) = Q(:,i)' * v(:,j); 
        v(:,j) = v(:,j) - R(i, j) * Q(:,i); 
    end
end
end