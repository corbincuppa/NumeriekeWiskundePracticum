% Opdracht 11: te hoge graad van de benaderende veelterm.
clear; close all;
load("data3.mat");

% Hoge graad is aantal datapunten min 1
coeff_hoge_graad = kkb_normaalvgl(x, y, numel(x)-1); 

% Matrix A bepalen bij graad numel(x) - 1 (te hoge graad)
n = numel(x) - 1;
x = x(:);
y = y(:);
A = zeros(length(x), n+1);

for i = 0:n
    A(:, i+1) = x.^i;   
end

M = A' * A;

%disp(cond(A)); % conditiegetal van matrix A
%disp(cond(M)); % conditie van de normaal vergelijkinge  = conditie van A' * A


load("data3.mat");
x = x(:);
disp("~~~~~~~~~~~~~~~~~~data3~~~~~~~~~~~~~~~~~~~")
for n = 1:numel(x)
    A = x.^(0:n);
    [~, p] = chol(A'*A);   % p > 0 betekent: chol mislukt
    M = A' * A;
    fprintf('graad %2d: cond(A) = %.2e, cond(M) = %.2e, p = %d\n', n, cond(A), cond(M), p);
end


load("data4.mat");
x = x(:);
disp("~~~~~~~~~~~~~~~~~~data4~~~~~~~~~~~~~~~~~~~")
for n = 1:numel(x)
    A = x.^(0:n);
    [~, p] = chol(A'*A);   % p > 0 betekent: chol mislukt
    M = A' * A;
    fprintf('graad %2d: cond(A) = %.2e, cond(M) = %.2e, p = %d\n', n, cond(A), cond(M), p);
end

