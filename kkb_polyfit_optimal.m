function [c, n] = kkb_polyfit_optimal(x,y)
%KKB_POLYFIT_OPTIMAL Bepaal de grad en de coefficienten van de benaderde
%   veelterm van x en y.
%   
%   INPUT:
%       x           De gegeven x-waarden
%       y           De gegeven y-waarden
%
%   OUTPUT:
%       c           De coeffcienten gevonden door polyfit voor x en y
%       n           De opitmale graad van de polynomiaal
%
arguments (Input)
    x
    y
end

arguments (Output)
    c
    n
end

% N equidistant verdeelde punten: hier gegeven x-waarden

% Voor elke graad, vergelijk waarden (zie stopconditie) om n te bepalen
m = numel(x); % aantal elementen

eps = 1.64024*exp(-14); % stopconditie

coeff = polyfit(x, y, 1);
f_vorige = polyval(coeff,x);
for i = 2:m-1
    coeff = polyfit(x, y, i);
    f_nieuwe = polyval(coeff,x);
    if(norm(f_nieuwe - f_vorige) <= eps)
        break;
    end

    f_vorige = f_nieuwe;
end
c = coeff;
n = i;

end