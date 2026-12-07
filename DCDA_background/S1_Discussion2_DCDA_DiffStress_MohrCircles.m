% =========================================================================
% S1_Discussion2_DCDA_DiffStress_MohrCircles.m
%
% [Overview] For each borehole direction, plots the in-plane differential stress
%            normal to the borehole axis (the quantity measured by DCDA) as the
%            distance from the origin (half-cut view, Y < 0 removed).
%            Black circles = diameters of the three Mohr circles (boreholes
%            along the principal axes).
%            Red dashed lines = "pinch" directions with zero in-plane
%            differential stress (nz^2 = stress shape ratio Phi).
%
% [References] DCDA: Funato & Ito (2017) IJRMMS 91:112-118, doi:10.1016/j.ijrmms.2016.11.002
%              3-D stress from DCDA on cores of several directions:
%              Dargahizarandi et al. (2025) RMRE 58:4377-4401
%              Stress shape ratio: Angelier (1979) Tectonophysics 56:T17-T26
% [Scope] Isotropic linear elasticity is assumed. Elastic anisotropy changes the
%         differential stress estimated by DCDA (Ziegler & Valley, 2021, RMRE 54:6511-6532).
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
figure('Color', 'w', 'Position', [100 100 850 650]);
ax = axes;
S1_Sub_plot_diff_stress(P, ax);
S1_Sub_apply_view(P, ax, 35, 20);      % view, lighting and fonts (set in S1_params.m)
