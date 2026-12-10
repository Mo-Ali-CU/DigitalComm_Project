function B = bchSetup(n, k)
% BCHSETUP  Toolbox-free narrow-sense binary BCH code of length n = 2^m - 1, dimension k.
% Builds the GF(2^m) tables, the generator polynomial and the parity matrix
% (codeword = [message, parity]).  Used only when MATLAB's bchenc/bchdec are not available.
persistent cache
if isempty(cache), cache = struct(); end
key = sprintf('c%d_%d', n, k);
if isfield(cache, key), B = cache.(key); return; end

m = round(log2(n + 1));
prim = containers.Map({3,4,5,6,7,8}, {11, 19, 37, 67, 137, 285});   % primitive polynomials
pp = prim(m);

% ---- GF(2^m) exp / log tables:  expT(e+1) = alpha^e,  logT(v) = e ----
expT = zeros(1, n);  logT = zeros(1, n);  v = 1;
for e = 0:n-1
    expT(e+1) = v;  logT(v) = e;
    v = bitshift(v, 1);
    if v > n, v = bitxor(v, pp); end
end
B.n = n; B.k = k; B.m = m; B.exp = expT; B.log = logT;

% ---- generator polynomial: lcm of the minimal polynomials of alpha^1 .. alpha^2t ----
% t is the LARGEST designed error-correcting capability giving dimension k
% (e.g. (255,131): t = 16, 17 and 18 share one generator -> the code corrects t = 18).
t = 0;
while true
    t = t + 1;
    g = genPoly(t, B);
    if n - (numel(g) - 1) <= k, break; end
end
if n - (numel(g) - 1) ~= k, error('No narrow-sense BCH code (%d,%d)', n, k); end
while numel(genPoly(t + 1, B)) == numel(g), t = t + 1; end
g = genPoly(t, B);
assert(all(g == 0 | g == 1));
B.t = t;  B.g = g;

% ---- parity matrix: row j = x^(n-j) mod g(x)  (message bit j has degree k-j) ----
P = zeros(k, n-k);  row = g(2:end);                     % x^(n-k) mod g
P(1,:) = row;
for i = 2:k
    top = row(1);
    row = [row(2:end), 0];
    if top, row = xor(row, g(2:end)); end
    P(i,:) = row;
end
B.Gp = P(end:-1:1, :);                                  % message bit 1 <-> highest degree

% ---- syndrome matrix, in bits:  S_j = sum_idx r(idx) * alpha^(j*(n-idx)) ----
idx = (1:n).';  jj = 1:2*t;
V = expT(mod(jj .* (n - idx), n) + 1);                  % n x 2t field elements
Vb = zeros(n, 2*t*m);
for b = 0:m-1
    Vb(:, b+1:m:end) = bitand(bitshift(V, -b), 1);
end
B.Vb = Vb;
cache.(key) = B;
end

function c = gfmulV(a, s, B)
% multiply every element of vector a by the scalar s in GF(2^m)
c = zeros(size(a));  nz = a ~= 0;
if s ~= 0, c(nz) = B.exp(mod(B.log(a(nz)) + B.log(s), B.n) + 1); end
end

function g = genPoly(t, B)
% product of (x - alpha^r) over the cyclotomic cosets of 1..2t   (highest degree first)
n = B.n;  m = B.m;  roots = [];
for j = 1:2*t
    if ~any(roots == mod(j, n))
        c = j;
        for i = 1:m, roots(end+1) = mod(c, n); c = mod(2*c, n); end %#ok<AGROW>
    end
end
g = 1;
for r = unique(roots)
    gnew = [g, 0];
    gnew(2:end) = bitxor(gnew(2:end), gfmulV(g, B.exp(r+1), B));
    g = gnew;
end
end
