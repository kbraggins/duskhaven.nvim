local M = {}

M.defaults = {
	-- Set to false to disable italics across all highlight groups. Markup
	-- emphasis (e.g. *italic* in markdown) is kept.
	italic = true,

	-- Set to false to disable bold text across all highlight groups. Markup
	-- emphasis (e.g. **bold** in markdown) is kept.
	bold = true,

	-- Set to true to drop the background from the editor surface so a
	-- transparent terminal shows through. Floats, popups and pickers keep
	-- their background on purpose
	transparent = false,

	-- Override individual palette colors. Merged over the base palette before
	-- any highlight group is built, so a change here applies theme-wide:
	--
	--   palette = { orange = "#ff8c42" }
	palette = {},

	-- Additional highlight groups to set/override, applied after the theme's
	-- own groups. An override is merged over what the group currently
	-- displays, so it only has to name what it wants to change, and is not
	-- subject to the `italic` and `bold` options above:
	--
	--   highlight_overrides = { Comment = { fg = "#7a7a7a", italic = true } }
	highlight_overrides = {},

	-- The same three options for dawnhaven, the light scheme. The ones above only
	-- affect duskhaven, since what suits one background rarely works on the
	-- other: on a dark terminal, a transparent dawnhaven is dark text on dark.
	-- `italic` and `bold` apply to both.
	dawnhaven = {
		transparent = false,
		palette = {},
		highlight_overrides = {},
	},
}

M.options = vim.deepcopy(M.defaults)

-- A typo (`{ transparant = true }`, `palette = { orage = ... }`) would merge
-- cleanly and simply never be read. This reports the error.
local function warn_unknown_keys(given, known, singular, plural)
	local unknown = {}
	for name in pairs(given) do
		if known[name] == nil then
			table.insert(unknown, tostring(name))
		end
	end
	if #unknown > 0 then
		table.sort(unknown)
		vim.schedule(function()
			vim.notify(
				("duskhaven: unknown %s in `setup()`: %s"):format(
					#unknown == 1 and singular or plural,
					table.concat(unknown, ", ")
				),
				vim.log.levels.WARN
			)
		end)
	end
end

local validation_ns

-- Error levels point past `M.setup` and `require("duskhaven").setup` to the
-- user's call, so the message names their config rather than this file.
local function expect(value, kind, path, level)
	if type(value) ~= kind then
		error(("duskhaven: %s must be a %s"):format(path, kind), level or 4)
	end
end

-- Validates one scheme's `palette` and `highlight_overrides`. `prefix` is where
-- they sit in the options, for error messages. Called from `M.setup`, so its
-- error levels are one deeper.
local function validate_overrides(options, prefix)
	local palette_path = prefix .. "palette"
	expect(options.palette, "table", palette_path, 5)
	for name, color in pairs(options.palette) do
		expect(name, "string", palette_path .. " key", 5)
		expect(color, "string", palette_path .. "." .. name, 5)
		if
			(color:sub(1, 1) == "#" and not color:match("^#%x%x%x%x%x%x$"))
			or vim.api.nvim_get_color_by_name(color) == -1
		then
			error(("duskhaven: %s.%s has invalid color %q"):format(palette_path, name, color), 4)
		end
	end
	local overrides_path = prefix .. "highlight_overrides"
	expect(options.highlight_overrides, "table", overrides_path, 5)
	-- Let Neovim validate its own highlight API in an inactive namespace,
	-- before committing options or clearing the currently active colorscheme.
	validation_ns = validation_ns or vim.api.nvim_create_namespace("duskhaven.validation")
	for name, hl in pairs(options.highlight_overrides) do
		expect(name, "string", overrides_path .. " key", 5)
		expect(hl, "table", overrides_path .. "." .. name, 5)
		local ok, err = pcall(vim.api.nvim_set_hl, validation_ns, name, hl)
		if not ok then
			error(("duskhaven: %s.%s: %s"):format(overrides_path, name, err), 4)
		end
	end
end

M.setup = function(opts)
	if opts == nil then
		opts = {}
	end
	expect(opts, "table", "options")
	local options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts)
	for _, name in ipairs({ "italic", "bold", "transparent" }) do
		expect(options[name], "boolean", name)
	end
	expect(options.dawnhaven, "table", "dawnhaven")
	expect(options.dawnhaven.transparent, "boolean", "dawnhaven.transparent")
	validate_overrides(options, "")
	validate_overrides(options.dawnhaven, "dawnhaven.")
	warn_unknown_keys(opts, M.defaults, "option", "options")
	warn_unknown_keys(options.palette, require("duskhaven.palette"), "palette color", "palette colors")
	warn_unknown_keys(options.dawnhaven, M.defaults.dawnhaven, "dawnhaven option", "dawnhaven options")
	warn_unknown_keys(
		options.dawnhaven.palette,
		require("duskhaven.palette_dawn"),
		"dawnhaven palette color",
		"dawnhaven palette colors"
	)
	M.options = options
end

--- The table holding a scheme's own options: `transparent`, `palette` and
--- `highlight_overrides`.
M.scheme_options = function(scheme)
	return scheme == "dawnhaven" and M.options.dawnhaven or M.options
end

--- A scheme's base palette with any user overrides merged in.
---@param scheme? "duskhaven"|"dawnhaven" Defaults to the active one, or
--- duskhaven when neither is active.
---@return table<string, string>
M.colors = function(scheme)
	scheme = scheme or vim.g.colors_name
	local palette = require(scheme == "dawnhaven" and "duskhaven.palette_dawn" or "duskhaven.palette")
	return vim.tbl_extend("force", palette, M.scheme_options(scheme).palette)
end

--- The same palette, but reading a color it does not define raises instead of
--- returning nil. A typo like `colors.blue_ligt` otherwise produces a highlight
--- group that is simply missing a foreground, with no error to trace it back to.
--- Used when building the theme's own groups; `M.colors` stays permissive for
--- callers outside the theme.
---@return table<string, string>
M.strict_colors = function(scheme)
	return setmetatable(M.colors(scheme), {
		__index = function(_, name)
			error(("duskhaven: unknown palette color '%s'"):format(tostring(name)), 2)
		end,
	})
end

return M
