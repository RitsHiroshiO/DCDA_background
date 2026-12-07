function S1_Sub_plot_normal_stress(P, ax)
% S1_SUB_PLOT_NORMAL_STRESS  Surface whose distance from the origin is the normal stress
%                     sigma_n on the plane normal to each direction
%
%   sigma_n(n) = sigma1*nx^2 + sigma2*ny^2 + sigma3*nz^2   (= n' * sigma * n)
%   This display is known as the "Reynolds glyph" for stress tensors:
%   Hashash, Yao & Wotring (2003) Int J Numer Anal Methods Geomech 27:603-626,
%   doi:10.1002/nag.288 (originally attributed to Moore, Schorn & Moore, 1995).
%   It is different from Cauchy's stress quadric (radius proportional to 1/sqrt(sigma_n)).
%
%      Ogasawara et al. (2026), DCDA_background.
%      For authorship, license and citation details, see README.md and
%      CITATION.cff at https://github.com/RitsHiroshiO/DCDA_background
%      SPDX-License-Identifier: MIT
%
%      This code was developed with substantial help from generative AI
%      (Anthropic Claude and Google Gemini). Equations, coefficients and
%      references were checked against the original papers.

if nargin < 2 || isempty(ax), ax = gca; end
G  = S1_Sub_inplane_stress(P, false);
sn = P.sigma1*G.nx.^2 + P.sigma2*G.ny.^2 + P.sigma3*G.nz.^2;
surf(ax, sn.*G.nx, sn.*G.ny, sn.*G.nz, sn, 'EdgeColor', 'none');
colormap(ax, parula);
cb = colorbar(ax);  cb.Label.String = 'Normal stress \sigma_n [MPa]';
axis(ax, 'equal');  grid(ax, 'on');
S1_Sub_axis_labels(P, ax);
title(ax, 'Normal stress for each direction (distance = \sigma_n)');
end
