function pb = codedTheory(code, ebNoDB)
% CODEDTHEORY  Theoretical bit error rate of a block code, hard decision, coded-bit error prob. p.
%   Hamming : EXACT.  Pb = (1/k) * sum_w A(w) p^w (1-p)^(n-w), where A(w) = total number of
%             information-bit errors left by the decoder over all channel error patterns of
%             weight w (counted with MATLAB's own decode() on the all-zero codeword; the code is
%             linear so this is valid for every codeword).  The usual approximation
%             (1/n)*sum j*C(n,j)p^j(1-p)^(n-j) is ~1.5x too low for Hamming, because a decoder
%             that fails adds one more error (j -> j+1).
%   BCH     : Pb ~ (1/n) * sum_{j=t+1}^{n} j * C(n,j) p^j (1-p)^(n-j)   (t = 18, very tight)
% p = coded-bit error probability of the modulation, with Ec = R*Eb:
%   BPSK / QPSK : p = Q(sqrt(2 R Eb/N0))        Gray 16-QAM : p = 0.75 Q(sqrt(0.8 R Eb/N0))
n = code.n;  t = code.t;  R = code.k / code.n;
g = 10.^(ebNoDB/10);
Q = @(x) 0.5*erfc(x/sqrt(2));
switch code.scheme
    case {'BPSK', 'QPSK'}, p = Q(sqrt(2*R*g));
    case '16QAM',          p = 0.75*Q(sqrt(0.8*R*g));
    otherwise, error('No coded theory for %s', code.scheme);
end
if strcmp(code.type, 'hamming')
    A  = hammingErrorTable(code);                % A(w+1), w = 0..n
    w  = 0:n;
    pb = arrayfun(@(pp) sum(A(:).' .* pp.^w .* (1-pp).^(n-w)) / code.k, p);
    return
end
lnC = @(n, j) gammaln(n+1) - gammaln(j+1) - gammaln(n-j+1);
j   = t+1:n;
pb  = arrayfun(@(pp) (1/n) * sum(j .* exp(lnC(n, j) + j*log(pp) + (n-j)*log(1-pp))), p);
end

function A = hammingErrorTable(code)
% A(w+1) = information-bit errors summed over all error patterns of weight w (all 2^n patterns)
persistent cache
if isempty(cache), cache = struct(); end
key = sprintf('c%d_%d', code.n, code.k);
if isfield(cache, key), A = cache.(key); return; end
n = code.n;
E = mod(floor((0:2^n-1).' ./ 2.^(0:n-1)), 2);    % every error pattern, one per row
d = decode(E, n, code.k, 'hamming/binary');      % decoded message (true message = all zeros)
A = accumarray(sum(E, 2) + 1, sum(d, 2), [n+1 1]);
cache.(key) = A;
end
