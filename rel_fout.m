function [rel_fout] = rel_fout(exact,benadering)
%REL_FOUT Summary of this function goes here
%   Detailed explanation goes here
arguments (Input)
    exact
    benadering
end

arguments (Output)
    rel_fout
end

rel_fout = (abs(exact-benadering))/(abs(exact));
end