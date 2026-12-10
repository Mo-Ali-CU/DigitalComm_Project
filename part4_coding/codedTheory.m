function pb = codedTheory(code, ebNoDB)
% CODEDTHEORY  Theoretical bit error rate of a t-error-correcting block code, hard decision:
%   Pb ~ (1/n) * sum_{j=t+1}^{n} j * C(n,j) p^j (1-p)^(n-j)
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
lnC = @(n, j) gammaln(n+1) - gammaln(j+1) - gammaln(n-j+1);
j   = t+1:n;
pb  = arrayfun(@(pp) (1/n) * sum(j .* exp(lnC(n, j) + j*log(pp) + (n-j)*log(1-pp))), p);
end
