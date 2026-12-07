% =========================================================================
% S1_Discussion3_Linked_NormalStress_DiffStress.m
%
% [Overview] Left: normal stress surface (S1_Discussion1). Right: in-plane
%            differential stress normal to the borehole axis (the quantity
%            measured by DCDA; S1_Discussion2). The two views are linked: when one
%            is rotated with the mouse, the other rotates in the same way.
%            Use it to compare the stress tensor itself (left) with the
%            quantity that DCDA measures (right).
%
% [Points to observe]
%   * Compare the directions of the maximum and minimum on the left (sigma1 and
%     sigma3 axes) with the maximum on the right (borehole along the sigma2
%     axis, sigma1 - sigma3) and the pinch (zero in-plane differential stress).
%   * Black circles on the right = diameters of the three Mohr circles.
% [References and scope] See the headers of S1_Discussion1 and S1_Discussion2.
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

P   = S1_params();
fig = figure('Color', 'w', 'Position', [50 200 1500 650]);
S1_Sub_fit_figure(fig, 1500, 650);  % smaller if the screen is small
ax1 = axes(fig);  S1_Sub_plot_normal_stress(P, ax1);
ax2 = axes(fig);  S1_Sub_plot_diff_stress(P, ax2);
for ax = [ax1 ax2]
    S1_Sub_apply_view(P, ax, 35, 20);      % view, lighting and fonts (set in S1_params.m)
end
% Fixed positions (fractions of the window), set after the fonts. Space is left for the
% two-line titles, the axis labels and the colour bars, so that nothing overlaps.
ax1.Position = [0.06, 0.12, 0.32, 0.70];
ax2.Position = [0.56, 0.12, 0.32, 0.70];
setappdata(fig, 'StoreTheLink', linkprop([ax1 ax2], {'CameraPosition', 'CameraUpVector'}));
rotate3d(fig, 'on');                % rotate by dragging with the mouse
