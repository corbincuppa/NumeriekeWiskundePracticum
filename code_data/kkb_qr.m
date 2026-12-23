% function x = kkb_qr(x, y, n)
%
% Bepaal de kleinstekwadratenbenadering van graad n voor een
% dataset (x_i, y_i) via de gereduceerde QR-factorisatie met de
% ingebouwde functie qr.
%
% Input:
%   x           x-coördinaten van de datapunten, vector [m x 1] of
%               [1 x m]
%   y           y-coördinaten van de datapunten, vector [m x 1] of
%               [1 x m]
%   n           graad van de benaderende veelterm (n < m)
% Output:
%   x           coëfficiënten van de veelterm in dalende machten,
%               vector [1 x (n+1)]
function x = kkb_qr(x, y, n)
x = x(:);
y = y(:);
A = zeros(length(x), n+1);
for i = 0:n
    A(:, i+1) = x.^i;
end

[Q, R] = qr(A, 0);
z = Q' * y;          % R*c = Q'*y
c = R \ z;           % achterwaartse substitutie
x = flipud(c).';
end