% isCorrect.m
% Controleert zonder de ingebouwde functie qr of grams1 en grams2 een 
% correcte QR-ontbinding geven: Q*R = A, Q'*Q = I en R is bovendriehoeks.

clear; close all;

epsilon = 1e-10;   % tolerantie voor afrondingsfouten
rng(0);            % vaste seed, zodat de test herhaalbaar is
A = rand(10);      % willekeurige 10 x 10-matrix

for alg = 1:2
    if alg == 1
        [Q, R] = grams1(A);
    else
        [Q, R] = grams2(A);
    end

    fout_A   = norm(Q*R - A);           % Q*R moet gelijk zijn aan A
    fout_Q   = norm(Q'*Q - eye(10));    % Q moet orthonormale kolommen hebben
    driehoek = istriu(R);               % R moet bovendriehoeks zijn

    fprintf("grams%d: ||QR - A|| = %.3e, ||Q'Q - I|| = %.3e, " + ...
        "R bovendriehoeks: %s", alg, fout_A, fout_Q, string(driehoek));

    if fout_A < epsilon && fout_Q < epsilon && driehoek
        fprintf('  -> OK\n');
    else
        fprintf('  -> NIET OK\n');
    end
end