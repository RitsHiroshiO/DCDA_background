function ftype = S1_Sub_lischmitt1998_fracture_type(S1, S2, Sz)
% S1_SUB_LISCHMITT1998_FRACTURE_TYPE  Expected drilling-induced core-fracture TYPE
% from the stress-domain map of Li & Schmitt (1998, JGR 103(B3):5225-5239, Fig. 13)
%
%   ftype = S1_Sub_lischmitt1998_fracture_type(S1, S2, Sz)
%     S1 >= S2 : principal stresses in the plane normal to the core axis
%                (S_H and S_h of Li & Schmitt) [MPa]
%     Sz       : stress along the core axis (S_v of Li & Schmitt) [MPa]
%   ftype = 1 : petal / petal-centerline fracture   (unshaded domain)
%           2 : core disk initiating at the kerf     (light shading)
%           3 : core disk initiating at the root     (dark shading)
%
% Boundaries DIGITIZED from Fig. 13 (axes Sh/SH vs Sv/SH):
%   petal / disk   :  Sv/SH = 4.0 * (Sh/SH)        (line through origin and (1,4))
%   kerf  / root   :  Sv/SH = 1.22 * (Sh/SH - 0.18) (approx.; through (1,1))
%
% IMPORTANT LIMITATIONS
%   * Fig. 13 gives the fracture TYPE assuming a fracture forms; it is NOT an
%     occurrence criterion. Occurrence requires the tension (Fig. 12) to exceed
%     the tensile strength. Li & Schmitt's Fig. 12 is a local PEAK tension at
%     the kerf, whereas Kaga et al. (2003) require propagation across the whole
%     section (critical tensile stress); the two can disagree.
%   * Model: vertical hole parallel to a far-field principal stress, isotropic
%     elastic, nu = 0.25, core diameter / hole diameter = 1/2, stub length = d/4,
%     no mud pressure or bit load. Applying it to inclined holes (in-plane
%     principal stresses S1, S2 and axial normal stress Sz, ignoring the
%     antiplane shear) is an approximation.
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

x = S2 ./ S1;          % Sh/SH
y = Sz ./ S1;          % Sv/SH
ftype = 2 * ones(size(S1));
ftype(y > 4.0 * x) = 1;
ftype(y < 1.22 * (x - 0.18)) = 3;
ftype(isnan(S1) | isnan(S2) | isnan(Sz)) = NaN;
end
