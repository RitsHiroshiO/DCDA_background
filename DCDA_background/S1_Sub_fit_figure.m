function S1_Sub_fit_figure(fig, w, h)
% S1_SUB_FIT_FIGURE  Make a figure window as large as w x h pixels, but small enough to fit
%                    in the screen (the ratio w:h is kept), and put it at the centre
%
%   S1_Sub_fit_figure(fig, 1500, 650)
%
%   The size of the primary screen is read, so the whole window (with its title bar and
%   tool bar) is shown also on a laptop. Docked figures (for example in MATLAB Online)
%   are not changed. The same method as fit_figures_to_screen.m (DCDA course, 27 Nov 2026).
%
%      Ogasawara et al. (2026), DCDA_background.
%      For authorship, license and citation details, see README.md and
%      CITATION.cff at https://github.com/RitsHiroshiO/DCDA_background
%      SPDX-License-Identifier: MIT
%
%      This code was developed with substantial help from generative AI
%      (Anthropic Claude and Google Gemini).

MARGIN_LR = 8;  MARGIN_TOP = 30;  MARGIN_BOTTOM = 50;   % screen edges, taskbar / Dock
DECOR_W   = 16; DECOR_H    = 110;                       % window frame, title bar and tool bar
try
    if strcmpi(get(fig, 'WindowStyle'), 'docked'), return; end
    oldUnits = get(groot, 'Units');
    set(groot, 'Units', 'pixels');
    scr = get(groot, 'ScreenSize');
    mon = get(groot, 'MonitorPositions');
    set(groot, 'Units', oldUnits);
    if isempty(mon), mon = scr; end
    i = find(mon(:,1) == 1 & mon(:,2) == 1, 1);
    if isempty(i), i = 1; end
    p = mon(i, :);
    if any(~isfinite(p)) || p(3) < 200 || p(4) < 200, p = scr; end
    maxW = p(3) - 2*MARGIN_LR - DECOR_W;
    maxH = p(4) - MARGIN_TOP - MARGIN_BOTTOM - DECOR_H;
    s  = min([1, maxW / w, maxH / h]);
    w2 = floor(w * s);  h2 = floor(h * s);
    x  = p(1) + floor((p(3) - w2) / 2);
    y  = p(2) + MARGIN_BOTTOM + DECOR_W/2 + floor((maxH - h2) / 2);
    u = get(fig, 'Units');
    set(fig, 'Units', 'pixels', 'Position', [x, y, w2, h2]);
    set(fig, 'Units', u);
catch err
    fprintf('Could not fit the figure to the screen: %s\n', err.message);
end
end
