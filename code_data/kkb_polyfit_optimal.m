% function [c, n] = kkb_polyfit_optimal(x, y)
%
% Bepaal de optimale graad van de benaderende veelterm met het
% stopcriterium ||F_i - F_{i-1}|| <= tol, met F_i de waarden van de
% veelterm van graad i in de datapunten.
%
% Input:
%   x           x-coördinaten van de datapunten, vector
%   y           y-coördinaten van de datapunten, vector
% Output:
%   c           coëfficiënten (polyfit) van de veelterm van graad n
%   n           optimale graad
function [c, n] = kkb_polyfit_optimal(x, y)
m = numel(x);                          % aantal datapunten
tol = 1.64024e-14;                     % stopconditie

coeff = polyfit(x, y, 1);
coeff_vorige = coeff;                  % coëfficiënten van de vorige graad
f_vorige = polyval(coeff, x);
for i = 2:m-1
    coeff = polyfit(x, y, i);
    f_nieuwe = polyval(coeff, x);
    if norm(f_nieuwe - f_vorige) <= tol
        break;
    end
    f_vorige = f_nieuwe;
    coeff_vorige = coeff;
end
c = coeff_vorige;                      % coëfficiënten van graad i-1
n = i - 1;
end