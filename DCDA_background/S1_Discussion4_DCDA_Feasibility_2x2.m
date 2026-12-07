% =========================================================================
% S1_Discussion4_DCDA_Feasibility_2x2.m
%
% [Overview] Four linked views (2 x 2) for choosing borehole directions where
%            DCDA is feasible:
%            (a) in-plane differential stress (size of the DCDA signal)
%            (b) borehole breakout
%            (c) core discing (Kaga et al. 2003)
%            (d) expected fracture type if a fracture forms (Li & Schmitt 1998)
%            When one view is rotated with the mouse, all four rotate in the same way.
%
% [Points to observe] (values for the default 100/60/10 MPa, UCS 250 MPa, T0 10 MPa)
%   * Borehole along the sigma2 axis: the DCDA signal is the largest
%     (sigma1 - sigma3 = 90 MPa), but the breakout criterion is +40 MPa.
%     If the wall breaks and the hole becomes wider, the rods and bit can move
%     sideways in the hole. Only broken core may be recovered, or rock pieces
%     may block the hole and stop drilling.
%   * Borehole along the sigma3 axis: the signal is sigma1 - sigma2 = 40 MPa,
%     but the discing criterion is +4.9 MPa. Intact core of the length needed
%     for DCDA is difficult to recover.
%   * Borehole along the sigma1 axis: the signal is sigma2 - sigma3 = 50 MPa.
%     No breakout (-80 MPa), but the direction is grey (tensile stress inclined
%     to the core axis) and in the petal-type area.
%   * Borehole in a pinch direction: the signal is close to zero, but both
%     breakout (-130 MPa) and discing (-6 MPa) are not expected, so good core
%     can be recovered. The pinch direction gives the direction of the sigma2
%     axis and the stress shape ratio Phi. Data from cores whose sine curve has
%     an amplitude close to zero should therefore be used with care and not
%     discarded. Because a smaller amplitude has a larger relative error, the
%     measurement accuracy must be evaluated.
%
% [References] Differential stress: see the header of S1_Discussion2.
%   (b) Kirsch (1898) Z. VDI 42; Hiramatsu & Oka (1962) Mem. Fac. Eng. Kyoto Univ. 24;
%       Peska & Zoback (1995) JGR 100(B7):12791-12811, doi:10.1029/95JB00319
%   (c) Kaga, Matsuki & Sakaguchi (2003) IJRMMS 40:653-665, doi:10.1016/S1365-1609(03)00057-1
%   (d) Li & Schmitt (1998) JGR 103(B3):5225-5239, doi:10.1029/97JB02333
% [Scope and notes]
%   * (b) is a simplified criterion comparing the maximum hoop stress at the wall,
%     3*S1 - S2, with UCS. Mud pressure, pore pressure, axial stress, anti-plane
%     shear and the effect of hole size are ignored. White band = +-band MPa
%     around the boundary.
%   * (c) Grey = directions where the tensile stress is strongly inclined to the
%     core axis and discing is not likely. The coefficients were read from
%     Fig. 12 of Kaga et al. (HQ core, Poisson's ratio 0.25).
%   * (d) gives the type if a fracture forms, not whether it forms (core/hole
%     diameter 1/2, Poisson's ratio 0.25). The petal type appears when the axial
%     stress is more than about 4 times the in-plane minimum stress.
%   * For details, see S1_Sub_drilling_risks.m, S1_Sub_kaga2003_discing.m and
%     S1_Sub_lischmitt1998_fracture_type.m.
% [Requirements] MATLAB R2020b or later (uses tiledlayout and subtitle).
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
fig = figure('Color', 'w', 'Position', [30 30 1500 1150]);
S1_Sub_fit_figure(fig, 1500, 1150); % smaller if the screen is small
t   = tiledlayout(fig, 2, 2, 'TileSpacing', 'normal', 'Padding', 'compact');
ax(1) = nexttile(t);  S1_Sub_plot_diff_stress(P, ax(1));
ax(2) = nexttile(t);  S1_Sub_plot_risk(P, ax(2), 'breakout');
ax(3) = nexttile(t);  S1_Sub_plot_risk(P, ax(3), 'discing');
ax(4) = nexttile(t);  S1_Sub_plot_risk(P, ax(4), 'ftype');
labels = {'(a) ', '(b) ', '(c) ', '(d) '};
for k = 1:4
    s = ax(k).Title.String;             % a two-line title is a cell array
    if iscell(s), s{1} = [labels{k}, s{1}]; else, s = [labels{k}, s]; end
    ax(k).Title.String = s;
    S1_Sub_apply_view(P, ax(k), 35, 20);   % view, lighting and fonts (set in S1_params.m)
end
setappdata(fig, 'StoreTheLink', linkprop(ax, {'CameraPosition', 'CameraUpVector'}));
rotate3d(fig, 'on');                % rotate by dragging with the mouse
