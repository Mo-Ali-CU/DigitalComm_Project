function bhat = repetitionDecode(bits, R, K)
% REPETITIONDECODE  drop the padding, then majority vote over the R copies of each bit.
%   bits : L x F deinterleaved hard decisions,  K : information bits per OFDM symbol
F     = size(bits, 2);
bits  = bits(1:R*K, :);                            % drop padding
votes = reshape(bits, R, K, F);
bhat  = reshape(sum(votes, 1) > R/2, K, F);
end
