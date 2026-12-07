function cmap = S1_Sub_white_band_cmap(c_min, c_max, band, n)
% S1_SUB_WHITE_BAND_CMAP  Blue-white-red colour map. Values from -band to +band are pure white.
%   value < -band : blue (failure not expected), |value| <= band : white (boundary),
%   value > band  : red (failure expected)
%
%      Ogasawara et al. (2026), DCDA_background.
%      For authorship, license and citation details, see README.md and
%      CITATION.cff at https://github.com/RitsHiroshiO/DCDA_background
%      SPDX-License-Identifier: MIT
%
%      This code was developed with substantial help from generative AI
%      (Anthropic Claude and Google Gemini). Equations, coefficients and
%      references were checked against the original papers.

if nargin < 4, n = 256; end
v = linspace(c_min, c_max, n)';  cmap = ones(n, 3);
lo = v < -band;  hi = v > band;
f = (v(lo) - c_min) / (-band - c_min);  cmap(lo, :) = [f, f, ones(nnz(lo), 1)];
f = (v(hi) - band)  / (c_max - band);   cmap(hi, :) = [ones(nnz(hi), 1), 1 - f, 1 - f];
end
