% =========================================================================
% S1_Discussion1_NormalStress_Surface.m
%
% [Overview] Under a 3-D principal stress state, plots the normal stress
%            sigma_n on the plane normal to each direction as the distance from
%            the origin (a way to see the stress tensor in 3-D).
%
% [Reference] Hashash, Yao & Wotring (2003) IJNAMG 27:603-626, doi:10.1002/nag.288
%             Stress basics: Jaeger, Cook & Zimmerman (2007) Fundamentals of Rock Mechanics
% [Scope] Any principal stress values (compression positive). Change them in S1_params.m.
% [Requirements] MATLAB R2020b or later. Add this folder to the MATLAB path.
%
%      Ogasawara et al. (2026), DCDA_background.
%      For authorship, license and citation details, see README.md and
%      CITATION.cff at https://github.com/RitsHiroshiO/DCDA_background
%      SPDX-License-Identifier: MIT
%
%      This code was developed with substantial help from generative AI
%      (Anthropic Claude and Google Gemini). Equations, coefficients and
%      references were checked against the original papers.
% =========================================================================

P = S1_params();
figure('Color', 'w', 'Position', [150 150 750 600]);
ax = axes;
S1_Sub_plot_normal_stress(P, ax);
S1_Sub_apply_view(P, ax, 45, 30);      % view, lighting and fonts (set in S1_params.m)
