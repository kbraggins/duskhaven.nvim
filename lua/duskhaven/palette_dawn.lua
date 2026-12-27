-- The dawnhaven (light) palette. It has the same keys as `palette.lua`, and
-- each names the same role, so every highlight group works with either:
-- duskhaven's cream-on-navy becomes navy-on-cream, and each accent keeps its
-- hue family but is darkened to at least 4.5:1 contrast on `bg`.
return {
	bg = "#fbf8ec",
	bg_light = "#ece7d6",
	bg_dark = "#f4f0e1",
	fg = "#0c1021",
	fg_dim = "#33384f",

	orange = "#c04800",
	yellow = "#557200",
	amber = "#8f6500",
	magenta = "#c80086",
	blue = "#2456d6",
	blue_light = "#007590",
	blue_dark = "#4a5a94",
	red = "#b80f34",
	green = "#007a48",
	peach = "#a34e63",
	cream = "#6b5226",
	gray = "#5b5f68",
	comment = "#6a6e80",
	gray_dark = "#85899b",
	gray_darker = "#d5d5de",
	black = "#ece7d6",

	-- Diff backgrounds. Kept pale enough that syntax highlighting stays
	-- readable on top of them, since diff mode bands whole lines.
	diff_add = "#d9eccb",
	diff_delete = "#f8d9d8",
	diff_change = "#dfe7f5",
	diff_text = "#bdd0f2",
}
