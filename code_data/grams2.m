% function [Q, R] = grams2(A)
%
% Bepaal de QR-factorisatie van A met de klassieke Gram-Schmidt
% (algoritme 2).
%
% Input:
%   A           matrix met lineair onafhankelijke kolommen [m x n]
% Output:
%   Q           matrix met orthonormale kolommen [m x n]
%   R           bovendriehoeksmatrix [n x n], zodat A = Q*R
function [Q, R] = grams2(A)
[m, n] = size(A);
Q = zeros(m, n);
R = zeros(n, n);

for j = 1:n
    v(:,j) = A(:,j);

    for i = 1:j-1 
        R(i, j) = Q(:,i)' * A(:,j); 
        v(:,j) = v(:,j) - R(i, j) * Q(:,i); 
    end
    R(j, j) = norm(v(:,j), 2);
    Q(:,j) = v(:,j)/R(j, j);   
end  
end