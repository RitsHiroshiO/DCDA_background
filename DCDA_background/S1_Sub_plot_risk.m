function S1_Sub_plot_risk(P, ax, kind)
% S1_SUB_PLOT_RISK  Failure criterion shown as colour on the surface of the in-plane
%            differential stress (the shape)
%
%   S1_Sub_plot_risk(P, ax, kind)   kind = 'breakout' | 'discing' | 'ftype'
%     'breakout' : (3*S1 - S2) - UCS   blue = not expected / white = boundary / red = expected
%     'discing'  : sigma_tc - T0 (Kaga et al. 2003)  same colours;
%                  grey = necessary condition on the tensile stress direction not satisfied
%     'ftype'    : expected fracture type if a fracture forms (Li & Schmitt 1998)
%   For references and limitations, see the headers of S1_Sub_drilling_risks.m,
%   S1_Sub_kaga2003_discing.m and S1_Sub_lischmitt1998_fracture_type.m.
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
G = S1_Sub_inplane_stress(P, true);
R = S1_Sub_drilling_risks(P, G);
hold(ax, 'on');

switch kind
    case 'breakout'
        val = R.breakout;  lab = '(3S_1 - S_2) - UCS [MPa]';  sub = '';
        band = P.band;     c_lim = P.climBreak;
        ttl = sprintf('Borehole breakout (UCS = %g MPa)', P.UCS);
    case 'discing'
        val = R.discing;   lab = '\sigma_{tc} - T_0 [MPa]';
        band = P.bandDisc; c_lim = P.climDisc;
        ttl = sprintf('Core discing (Kaga et al. 2003; T_0 = %g MPa)', P.T0);
        sub = 'Grey: discing not likely (tensile stress inclined to the core axis)';
        Zg = G.Z;  Zg(R.discValid) = NaN;     % directions failing the condition = grey
        surf(ax, G.X, G.Y, Zg, 'FaceColor', [0.75 0.75 0.75], ...
             'EdgeColor', 'none');
    case 'ftype'
        surf(ax, G.X, G.Y, G.Z, R.ftype, 'EdgeColor', 'none');
        colormap(ax, [0.85 0.33 0.10; 0.60 0.80 0.95; 0.20 0.35 0.65]);
        caxis(ax, [0.5 3.5]);
        cb = colorbar(ax);  cb.Ticks = 1:3;
        cb.TickLabels = {'Petal', 'Disc (kerf)', 'Disc (root)'};
        finish(P, ax, 'Expected fracture type (Li & Schmitt 1998)', ...
               'Type if a fracture forms; not whether it forms');
        return
    otherwise
        error('kind must be breakout, discing or ftype.');
end

% Colour range +-c_lim (values beyond it take the darkest colour);
% white band +-band. Both are set in S1_params.m.
surf(ax, G.X, G.Y, G.Z, val, 'EdgeColor', 'none');
colormap(ax, S1_Sub_white_band_cmap(-c_lim, c_lim, band));
caxis(ax, [-c_lim c_lim]);
cb = colorbar(ax);  cb.Label.String = lab;
cb.Ticks = unique([-c_lim, -band, 0, band, c_lim]);
finish(P, ax, ttl, sub);
end

function finish(P, ax, ttl, sub)
hold(ax, 'off');
axis(ax, 'equal');  grid(ax, 'on');
S1_Sub_axis_labels(P, ax);
title(ax, ttl);
if ~isempty(sub), subtitle(ax, sub); end      % subtitle requires R2020b or later
end
