function x = kkb_qr(x, y, n)
% KKB_QR Lost het overgedetermineerde stelsel op door middel van de inge-bouwde qr routine. 
%   Input:
%       x:      de x-waarden
%       y:      de gefitte x-waarden
%       n:      de graad van de gefitte veelterm
%   Output:
%       x:      de coefficienten van de gefitte veelterm
arguments (Input)
    x
    y
    n
end

arguments (Output)
    x
end

A = zeros(size(x, 1), size(y, 1));
for j = 1:size(x, 1)
    for i  = 0:n
        A(j, i+1) = x(j, 1)^i;
    end
end
b = y;
[Q, R] = qr(A);
% Rx = Q'b
y = Q' * b; % Rx = y
coeffs = asubst([R, y]); % x = coeffs = R^-1 Q^* b
x = coeffs;
end