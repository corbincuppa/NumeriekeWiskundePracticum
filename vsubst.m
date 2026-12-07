% function y = vsubst(G)
%
% Voer een voorwaartse substitutie uit op een stelsel in 
% onderdriehoeksvorm.
%
% Input: 
%   G           uitgebreide matrix [L | b] met L 
%               onderdriehoeksmatrix [n x (n+1)]
% Output:
%   y           oplossing van het stelsel L*y = b, vector 
%               [n x 1]
function y = vsubst(G)
n = size(G, 1);
y = zeros(n, 1);

for k = 1:n
    y(k) = G(k, n+1);
    for i = 1: k-1
        y(k) = y(k) - G(k, i) * y(i);
    end
    y(k) = y(k) / G(k, k);
end
end