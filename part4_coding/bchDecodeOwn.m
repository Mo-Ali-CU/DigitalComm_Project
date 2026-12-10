function msg = bchDecodeOwn(r, n, k)
% BCHDECODEOWN  hard-decision BCH decoder (syndromes -> Berlekamp-Massey -> Chien search).
% Corrects up to t errors per row of r; if more are found the row is left unchanged
% (same behaviour as MATLAB's bchdec).  Returns the k message bits of each row.
B = bchSetup(n, k);  t = B.t;  m = B.m;
S = mod(r * B.Vb, 2);                                   % syndromes as bits
bad = find(any(S, 2)).';                                % only rows with errors need work
for row = bad
    sb  = reshape(S(row, :), m, []);                    % m x 2t
    syn = (2.^(0:m-1)) * sb;                            % 1 x 2t field elements
    [lambda, L] = berlekampMassey(syn, t, B);
    if L > t, continue; end
    val = zeros(1, n);                                  % lambda(alpha^-d), d = 0..n-1
    d   = 0:n-1;
    for i = 0:L
        if lambda(i+1) ~= 0
            val = bitxor(val, B.exp(mod(B.log(lambda(i+1)) - d*i, n) + 1));
        end
    end
    loc = find(val == 0) - 1;                           % error degrees
    if numel(loc) == L
        r(row, n - loc) = 1 - r(row, n - loc);
    end
end
msg = r(:, 1:k);
end

function [C, L] = berlekampMassey(S, t, B)
C = 1;  Bp = 1;  L = 0;  mm = 1;  b = 1;
for it = 0:2*t-1
    d = S(it+1);
    for i = 1:L
        if i+1 <= numel(C), d = bitxor(d, gfmul(C(i+1), S(it+1-i), B)); end
    end
    if d == 0
        mm = mm + 1;
    else
        coef = gfmul(d, gfinv(b, B), B);
        T = C;
        shifted = [zeros(1, mm), arrayfun(@(x) gfmul(coef, x, B), Bp)];
        len = max(numel(C), numel(shifted));
        C(end+1:len) = 0;  shifted(end+1:len) = 0;
        C = bitxor(C, shifted);
        if 2*L <= it
            L = it + 1 - L;  Bp = T;  b = d;  mm = 1;
        else
            mm = mm + 1;
        end
    end
end
C(end+1:L+1) = 0;
end

function c = gfmul(a, b, B)
if a == 0 || b == 0, c = 0; else, c = B.exp(mod(B.log(a) + B.log(b), B.n) + 1); end
end

function c = gfinv(a, B)
c = B.exp(mod(-B.log(a), B.n) + 1);
end
