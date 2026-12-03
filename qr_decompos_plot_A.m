[Q1, R1] = grams1(A);
[Q2, R2] = grams2(A);
[Q3, R3] = qr(A);

[m, n] = size(A);
x = 1:n;
y = 2.^(-x);

figure
semilogy(x, y, 'b-', 'LineWidth', 2); 

hold on
semilogy(x, diag(R1), 'o')
semilogy(x, diag(R2), 's')
semilogy(x, abs(diag(R3)), 'x')
hold off

legend("exact r_{jj} = 2^{-j}", "grams1", "grams2", "qr", 'Location', 'southwest')
xlabel("j"); ylabel("r_{jj}"); grid on
title("Diagonal elements of R")