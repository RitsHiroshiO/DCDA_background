# How to use: Session 1 "DCDA background"

## Goal of this session

In this session, we show 3D stress and the values that DCDA can measure as figures. The goal is to understand, by looking at the figures, why 3D stress can be determined when we analyze many cores from boreholes drilled in different directions.

In this folder, "differential stress" means the difference between the maximum and minimum principal stresses in the plane normal to the borehole axis. This follows Funato and Ito (2017). The maximum shear stress in that plane is half of the differential stress.

## File names

Every file name starts with `S1_`, the number of the session. Files of different sessions therefore have different names, even if you copy them into one folder.

| Start of the name | Meaning |
| --- | --- |
| `S1_Discussion…` | scripts that you run in the course |
| `S1_params.m` | parameter file. Change values only in this file |
| `S1_Sub_…` | functions called by the scripts. You do not need to open them |

Earlier versions (until November 2026) used the same names, such as `course_params.m`, in more than one session. If an old folder is still on the MATLAB path, MATLAB may silently use an old file. Remove old folders from the path (**Home > Set Path**), or delete them.

## Before you start

1. Make this folder (`DCDA_background`) the MATLAB working directory, or add it to the MATLAB path.
2. No input data files are needed. All stresses and rock strengths are set in `S1_params.m`.
3. MATLAB R2020b or later is needed (the scripts use `tiledlayout` and `subtitle`). No toolbox is needed.

![Flowchart](S1_Flowchart_ppt_en.png)

## Scripts that participants run

Run the scripts in this order. Each script opens one figure. After a figure is drawn, drag it with the mouse to rotate it. In figures with two or more views, all views rotate together.

### 1. S1_Discussion1_NormalStress_Surface.m

The distance from the origin to the surface shows the normal stress in each direction, including the σ1, σ2 and σ3 axes.

### 2. S1_Discussion2_DCDA_DiffStress_MohrCircles.m

The distance from the origin to the surface is equal to the differential stress (in MPa) in the plane normal to the borehole axis. This is the value that DCDA gives when a borehole is drilled in that direction.

- If you drill along the σ2 axis, the differential stress is σ1−σ3. This is the largest value that DCDA can measure.
- The DCDA value is zero in some directions (the "pinch"). These directions lie in the σ1–σ3 plane.
- Near the pinch, the DCDA value changes more with borehole direction than in other directions. With the default stresses (100/60/10 MPa), it changes by about 1.6 MPa per 1° near the pinch, and by about 0.8 to 1.0 MPa per 1° in most other directions. Boreholes near the pinch therefore help to constrain the 3D stress. However, the differential stress itself is close to zero there, so measurement errors have a larger relative effect.
- DCDA measures only the differential stress, which depends only on the deviatoric stress. If the sign of the deviatoric stress is reversed (the σ1 and σ3 axes are swapped), this surface and the pinch directions do not change (Φ becomes 1 − Φ). DCDA alone therefore cannot tell the σ1 direction from the σ3 direction. This is the "twin solution" in Session 3.

The pinch directions (n_x, n_y, n_z), with the axes X = σ1, Y = σ2 and Z = σ3, are:

$$
\begin{aligned}
n_x &= \pm\sqrt{\frac{\sigma_1-\sigma_2}{\sigma_1-\sigma_3}} = \pm\sqrt{1-\Phi},\\
n_y &= 0,\\
n_z &= \pm\sqrt{\frac{\sigma_2-\sigma_3}{\sigma_1-\sigma_3}} = \pm\sqrt{\Phi}
\end{aligned}
$$

Here, $\Phi = \dfrac{\sigma_2-\sigma_3}{\sigma_1-\sigma_3}$ is the stress shape ratio (Angelier, 1979). These equations come from the condition that, in the plane normal to the borehole axis, the normal stress in the σ2 direction is equal to the normal stress in the $(n_z, 0, -n_x)$ direction: $\sigma_1 n_z^2 + \sigma_3 n_x^2 = \sigma_2$ (for the stress transformation, see Jaeger et al., 2007). With the default stresses, Φ = 5/9 ≈ 0.56, and the pinch is tilted about 48° from the σ1 axis toward the σ3 axis.

### 3. S1_Discussion3_Linked_NormalStress_DiffStress.m

Normal stress (left) and differential stress (right) side by side. Compare the two shapes.

### 4. S1_Discussion4_DCDA_Feasibility_2x2.m

Four linked views: (a) DCDA signal (differential stress), (b) borehole breakout, (c) core discing, (d) fracture type. "Points to observe" are written at the top of the script.

- (b) Breakout criterion (3S1 − S2) − UCS, shown as colour on the differential stress surface. S1 and S2 are the maximum and minimum principal stresses in the plane normal to the borehole axis. The white band shows directions within ±5 MPa of the limit between breakout and no breakout.
- (c) Core discing criterion (Kaga et al., 2003). Grey shows directions where discing is not likely.
- (d) Fracture type if the core fractures (petal or disc; Li and Schmitt, 1998). This shows only the type, not whether a fracture occurs.

With the default stresses:

- A borehole along the σ2 axis (largest DCDA value) has a maximum hoop stress at the borehole wall of 3σ1−σ3 = 290 MPa, higher than the UCS (250 MPa). The breakout risk is high, so this direction may not be suitable for DCDA.
- In directions where discing or petal fractures are expected, it is difficult to get intact cores about 10 cm or longer, as DCDA needs. Avoid these directions.
- The breakout and discing criteria depend on the absolute stress values, not only on the differential stress. They give different results for the two twin solutions (see S1_Discussion2), so observations of breakout and discing can help to choose between them.

Use these figures when you plan drilling directions.

## Settings file

### S1_params.m

Sets the three principal stresses (default 100/60/10 MPa), UCS (250 MPa), T0 (10 MPa), colour ranges, font size and lighting. If you know the approximate stresses at your site, change the values here. All scripts use this file.

## Subfunctions (called by the scripts above)

| File | What it does |
|---|---|
| `S1_Sub_inplane_stress.m` | For each borehole direction, calculates the principal stresses S1 and S2 in the plane normal to the borehole axis, and the axial stress Sz |
| `S1_Sub_drilling_risks.m` | Calculates the values for the breakout, discing and fracture type criteria |
| `S1_Sub_kaga2003_discing.m` | Critical tensile stress for discing (Kaga et al., 2003; coefficients read from their Fig. 12) |
| `S1_Sub_lischmitt1998_fracture_type.m` | Fracture type (Li and Schmitt, 1998, Fig. 13) |
| `S1_Sub_plot_normal_stress.m` | Draws the normal stress surface |
| `S1_Sub_plot_diff_stress.m` | Draws the differential stress surface, Mohr circle diameters and pinch directions |
| `S1_Sub_plot_risk.m` | Draws one criterion as colour on the differential stress surface |
| `S1_Sub_white_band_cmap.m` | Colour map: blue (not expected), white (near the limit), red (expected) |
| `S1_Sub_axis_labels.m` | Labels of the principal stress axes |
| `S1_Sub_apply_view.m` | Sets the view angle, lighting and fonts |
| `S1_Sub_set_fonts.m` | Sets the font size of all text in a figure |
| `S1_Sub_fit_figure.m` | Makes a figure window small enough to fit in the screen (used in Discussion3 and 4) |

## Assumptions of the criteria

- Isotropic linear elasticity. Compression is positive.
- Breakout: compares 3S1 − S2 with UCS. Mud pressure, pore pressure and size effects are not included.
- Discing (Kaga et al., 2003): HQ core, Poisson's ratio 0.25.
- Fracture type (Li and Schmitt, 1998): core diameter to borehole diameter ratio 1/2, Poisson's ratio 0.25, borehole axis parallel to a principal stress.

## License

- Code (`.m`, `.mlx` and other program files): MIT License. See `S1_LICENSE` (the same as `LICENSE` of the repository).
- Text, figures and data (`.md`, `.png`, `.csv`, `.xlsx`): Creative Commons Attribution 4.0 International (CC BY 4.0). See `LICENSE-CC-BY-4.0`.
- The material is provided "as is", without warranty of any kind. Do not base decisions on mine safety on the results of this code alone. See README.md of the repository.

## References

- Angelier, J. (1979) Tectonophysics 56:T17–T26.
- Funato, A. and Ito, T. (2017) Int. J. Rock Mech. Min. Sci. 91:112–118, doi:10.1016/j.ijrmms.2016.11.002
- Jaeger, J. C., Cook, N. G. W. and Zimmerman, R. W. (2007) Fundamentals of Rock Mechanics, 4th ed. Blackwell.
- Kaga, N., Matsuki, K. and Sakaguchi, K. (2003) Int. J. Rock Mech. Min. Sci. 40:653–665, doi:10.1016/S1365-1609(03)00057-1
- Li, Y. and Schmitt, D. R. (1998) J. Geophys. Res. 103(B3):5225–5239, doi:10.1029/97JB02333
- Ogasawara, H. et al. (2024) Mater. Trans. 65(7):817–823, doi:10.2320/matertrans.MT-Z2024004
- Peška, P. and Zoback, M. D. (1995) J. Geophys. Res. 100(B7):12791–12811, doi:10.1029/95JB00319
