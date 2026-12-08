function v = maskZeros(v)
% MASKZEROS  zero cannot be drawn on a log axis -> NaN (never a made-up BER)
v(v == 0) = NaN;
end
