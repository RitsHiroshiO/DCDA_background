# SPDX-License-Identifier: MIT
"""Flowchart (ppt, landscape) of the Session 1 DCDA_background scripts, ja and en.
Usage: python flowchart_background.py OUTDIR"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fcbase import FC

T = {
"en": dict(
 p1="1. Settings", p2="2. Scripts participants run (in this order)", p3="3. Subfunctions",
 start="Start",
 par=("S1_params.m", "principal stresses:\n100, 60, 10 MPa\nUCS = 250 MPa, T0 = 10 MPa\ncolour ranges, font, lighting"),
 site="Know the stresses\nat your site?", siteyes="Yes → edit S1_params.m\nNo → use the default values",
 s=[("1. S1_Discussion1", "normal stress surface"),
    ("2. S1_Discussion2", "differential stress,\nMohr circles, pinch"),
    ("3. S1_Discussion3", "normal and differential\nstress side by side"),
    ("4. S1_Discussion4", "2×2: signal, breakout,\ndiscing, fracture type")],
 rot=("Rotate with the mouse", "views in one figure rotate together\n(linkprop + rotate3d)"),
 draw=("Drawing", "S1_Sub_plot_normal_stress\nS1_Sub_plot_diff_stress\nS1_Sub_plot_risk\nS1_Sub_white_band_cmap\nS1_Sub_axis_labels"),
 calc=("Calculation", "S1_Sub_inplane_stress: S1, S2, Sz\nfor each borehole direction"),
 risk=("Criteria", "S1_Sub_drilling_risks\nbreakout: 3S1 − S2 vs UCS\nS1_Sub_kaga2003_discing\nS1_Sub_lischmitt1998_fracture_type"),
 view=("Display", "S1_Sub_apply_view: view, lighting\nS1_Sub_set_fonts: font size"),
 calls="calls", nodata="No input data files.\nAll values are in S1_params.m."),
"ja": dict(
 p1="1. 設定", p2="2. 受講者が実行するスクリプト（この順に）", p3="3. 下請け関数",
 start="開始",
 par=("S1_params.m", "主応力：\n100、60、10 MPa\nUCS = 250 MPa、T0 = 10 MPa\n色の範囲・フォント・照明"),
 site="現場の応力が\n分かっている？", siteyes="はい → S1_params.m を書き換える\nいいえ → 初期値のまま",
 s=[("1. S1_Discussion1", "法線応力の曲面"),
    ("2. S1_Discussion2", "差応力・モール円・\nくびれ方位"),
    ("3. S1_Discussion3", "法線応力と差応力を\n左右に並べる"),
    ("4. S1_Discussion4", "2×2：信号・ブレイクアウト・\nディスキング・破壊型")],
 rot=("マウスで回転", "同じ図の中の視点は連動して回転\n（linkprop + rotate3d）"),
 draw=("描画", "S1_Sub_plot_normal_stress\nS1_Sub_plot_diff_stress\nS1_Sub_plot_risk\nS1_Sub_white_band_cmap\nS1_Sub_axis_labels"),
 calc=("計算", "S1_Sub_inplane_stress：孔の向きごとに\nS1、S2、Sz を求める"),
 risk=("判定", "S1_Sub_drilling_risks\nブレイクアウト：3S1 − S2 と UCS\nS1_Sub_kaga2003_discing\nS1_Sub_lischmitt1998_fracture_type"),
 view=("表示", "S1_Sub_apply_view：視点・照明\nS1_Sub_set_fonts：文字の大きさ"),
 calls="呼び出す", nodata="入力データファイルは不要。\n値はすべて S1_params.m で設定。"),
}

def ppt(lang, path):
    t = T[lang]
    f = FC(13.33, 7.5, 17, 13, 18, 12.5)
    f.panel(0.08, 0.08, 3.2, 7.32, t["p1"])
    f.panel(3.45, 0.08, 5.6, 7.32, t["p2"])
    f.panel(9.22, 0.08, 4.03, 7.32, t["p3"])
    # panel 1
    c1 = 1.68
    f.box2(c1, 0.95, 1.4, 0.42, t["start"], term=True)
    f.box2(c1, 2.2, 2.9, 1.45, *t["par"])
    f.hexa(c1, 3.75, 2.7, 0.8, t["site"])
    f.note(c1, 4.25, t["siteyes"])
    f.note(c1, 6.2, t["nodata"])
    f.arrow([(c1, 1.16), (c1, 1.475)])
    f.arrow([(c1, 2.925), (c1, 3.35)])
    f.arrow([(c1 + 1.35, 3.75), (3.35, 3.75), (3.35, 1.3), (3.95, 1.3)])
    # panel 2: two columns of four
    cx = 6.25; ys = [1.3, 2.42, 3.54, 4.66]; w, h = 4.6, 0.9      # one column of four
    for i, (ti, bo) in enumerate(t["s"]):
        f.box2(cx, ys[i], w, h, ti, bo)
    for r in range(3):
        f.arrow([(cx, ys[r] + h/2), (cx, ys[r+1] - h/2)])
    f.box2(cx, 6.45, 4.6, 0.9, *t["rot"])
    f.arrow([(cx, ys[3] + h/2), (cx, 6.0)])
    # panel 3
    c3 = 11.235
    f.box2(c3, 1.45, 3.6, 1.55, *t["draw"])
    f.box2(c3, 3.2, 3.6, 0.95, *t["calc"])
    f.box2(c3, 4.85, 3.6, 1.45, *t["risk"])
    f.box2(c3, 6.5, 3.6, 0.95, *t["view"])
    f.arrow([(9.05, 1.45), (c3 - 1.8, 1.45)], label=t["calls"], lpos=(9.22, 1.2), ha="center")
    f.arrow([(c3, 2.225), (c3, 2.725)])
    f.arrow([(c3, 3.675), (c3, 4.125)])
    f.arrow([(9.05, 6.5), (c3 - 1.8, 6.5)], label=t["calls"], lpos=(9.22, 6.25), ha="center")
    f.save(path)

if __name__ == "__main__":
    out = sys.argv[1]
    for lang in ("en", "ja"):
        ppt(lang, f"{out}/S1_Flowchart_ppt_{lang}.png")
