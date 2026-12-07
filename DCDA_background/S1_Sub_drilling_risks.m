function R = S1_Sub_drilling_risks(P, G)
% S1_SUB_DRILLING_RISKS  Criteria for drilling-induced failure for every borehole direction
%
%   R = S1_Sub_drilling_risks(P, G)      (G = S1_Sub_inplane_stress(P, ...))
%
%   R.breakout : (3*S1 - S2) - UCS   [MPa]  positive = breakout expected
%       Compares the maximum hoop stress at the borehole wall, 3*S1 - S2
%       (Kirsch, 1898; for any borehole direction: Hiramatsu & Oka, 1962;
%       Peska & Zoback, 1995), with UCS. Simplified criterion: mud pressure,
%       pore pressure, axial stress and anti-plane shear (Peska & Zoback, 1995)
%       are ignored. Breakouts form at the azimuth of the in-plane minimum
%       stress S2 (the S1 azimuth is 90 degrees from it).
%
%   R.discing  : sigma_tc - T0       [MPa]  positive = core discing expected
%       sigma_tc is the critical tensile stress of Kaga et al. (2003,
%       IJRMMS 40:653-665), taken as the maximum over all core lengths L/R.
%       Directions that do not satisfy the necessary condition on the direction
%       of tensile stress (Eqs. 1 and 2 of that paper) are set to NaN, and
%       R.discValid = false is returned for them.
%       See S1_Sub_kaga2003_discing.m for details and limitations.
%
%   R.ftype    : expected fracture type if a fracture forms
%                (Li & Schmitt, 1998, JGR 103:5225-5239, Fig. 13)
%       1 = petal / petal-centreline, 2 = disc initiating at the kerf,
%       3 = disc initiating at the root
%       This does not predict whether a fracture forms.
%       See S1_Sub_lischmitt1998_fracture_type.m.
%
%      Ogasawara et al. (2026), DCDA_background.
%      For authorship, license and citation details, see README.md and
%      CITATION.cff at https://github.com/RitsHiroshiO/DCDA_background
%      SPDX-License-Identifier: MIT
%
%      This code was developed with substantial help from generative AI
%      (Anthropic Claude and Google Gemini). Equations, coefficients and
%      references were checked against the original papers.
% -------------------------------------------------------------------------

R.breakout = (3*G.S1 - G.S2) - P.UCS;

[stc, ok] = S1_Sub_kaga2003_discing(G.S1, G.S2, G.Sz, G.sigma_m, 'max');
R.discing   = stc - P.T0;
R.discValid = ok;
R.discing(~ok) = NaN;

R.ftype = S1_Sub_lischmitt1998_fracture_type(G.S1, G.S2, G.Sz);
end
