vim.cmd("hi clear")
vim.o.background = "light"
vim.o.termguicolors = true
vim.g.colors_name = "chalk"

local p = {
	text = "#575b6d",
	fg = "#6f6d71",
	comment = "#8b8693",
	border = "#3d3d3d",
	selection = "#c7cbff",
	black = "#27272a",
	white = "#ffffff",

	-- grays, dark to light
	gray1 = "#1b1b1c",
	gray2 = "#2a2a2c",
	gray3 = "#313134",
	gray4 = "#615e68",
	gray5 = "#68646e",
	gray6 = "#6f6d74",
	gray7 = "#757379",

	-- accents
	red = "#7d6878",
	rose = "#ff9ea8",
	coral = "#f79292",
	orange = "#f5a191",
	gold = "#ffd700",
	green = "#90b99f",
	jade = "#54d6a2",
	cyan = "#85b5ba",
	link = "#5d82d9",
	indigo = "#4b6cb7",
	navy = "#214283",
	blue = "#797294",
	periwinkle = "#6f6a95",
	purple = "#7c59ba",
	plum = "#5c476e",
	lilac = "#d7c6f7",
	lavender = "#675e70",
	orchid = "#856788",
	magenta = "#d15a9d",
}

-- The background is transparent, so groups only set `bg` when it is visible.
-- An empty table clears Neovim's default for that group.
local groups = {
	-- Editor
	Normal = { fg = p.text },
	NormalNC = { fg = p.text },
	NormalFloat = { fg = p.text },
	FloatBorder = { fg = p.border },
	FloatTitle = { fg = p.text },
	Cursor = { fg = p.black, bg = p.fg },
	lCursor = { link = "Cursor" },
	CursorLine = {},
	ColorColumn = {},
	Conceal = { fg = p.gray1 },
	Directory = { fg = p.purple },
	EndOfBuffer = {},
	WinSeparator = { fg = p.gray2 },
	LineNr = { fg = p.text },
	CursorLineNr = { fg = p.gray7 },
	SignColumn = { fg = p.gray4 },
	FoldColumn = { fg = p.gray4 },
	Folded = { fg = p.text },
	MatchParen = { fg = p.plum, underline = true },
	NonText = { fg = p.gray4 },
	SpecialKey = { fg = p.gray6 },
	Whitespace = {},
	SnippetTabstop = {},
	StatusLine = { fg = p.text },
	StatusLineNC = { fg = p.text },
	StatusLineTerm = { fg = p.text },
	StatusLineTermNC = { fg = p.text },
	WinBar = { fg = p.text },
	WinBarNC = { fg = p.text },
	TabLine = { fg = p.gray4 },
	TabLineFill = {},
	TabLineSel = { fg = p.fg },
	Pmenu = { fg = p.text },
	PmenuSel = { fg = p.text, bg = p.selection },
	PmenuSbar = { bg = p.gray2 },
	PmenuThumb = { bg = p.gray3 },
	WildMenu = { fg = p.black, bg = p.purple },
	QuickFixLine = { fg = p.red, bg = p.gray2 },
	Visual = { bg = p.selection },
	VisualNOS = { bg = p.selection },
	Search = { fg = p.black, bg = p.lilac },
	CurSearch = { fg = p.black, bg = p.orange },
	IncSearch = { fg = p.black, bg = p.orange },
	Substitute = { fg = p.text, bg = p.navy },
	Title = { fg = p.green },
	ModeMsg = { fg = p.text },
	MoreMsg = { fg = "#a06487" },
	Question = { fg = p.purple },
	ErrorMsg = { fg = p.orange },
	WarningMsg = { fg = p.plum },
	SpellBad = { fg = p.orange, underline = true },
	SpellCap = { fg = p.plum },
	SpellLocal = { fg = p.plum },
	SpellRare = { fg = p.plum },

	-- Diff
	DiffAdd = { fg = p.text, bg = "#f2f7f3" },
	DiffChange = { fg = p.text, bg = "#fef4f2" },
	DiffDelete = { fg = p.text, bg = "#efedef" },
	DiffText = { fg = p.text, bg = "#fce3de" },
	Added = { fg = p.green },
	Changed = { fg = p.orange },
	Removed = { fg = p.red },

	-- Syntax
	Comment = { fg = p.comment },
	Constant = { fg = p.red },
	String = { fg = p.lavender },
	Character = { fg = p.green },
	Number = { fg = p.magenta },
	Float = { fg = p.magenta },
	Boolean = { fg = p.plum },
	Identifier = { fg = p.orchid },
	Function = { fg = p.blue },
	Statement = { fg = p.text },
	Conditional = { fg = p.blue },
	Repeat = { fg = p.purple },
	Label = { fg = p.purple },
	Operator = { fg = p.periwinkle },
	Keyword = { fg = p.purple },
	Exception = { fg = p.purple },
	PreProc = { fg = p.red },
	Include = { fg = p.purple },
	Type = { fg = p.text },
	StorageClass = { fg = p.plum },
	Structure = { fg = p.red },
	Typedef = { fg = p.plum },
	Special = { fg = p.blue },
	SpecialChar = { fg = p.plum },
	SpecialComment = { fg = p.gray4 },
	Tag = { fg = p.plum },
	Debug = { fg = p.plum },
	Underlined = { underline = true },
	Italic = { fg = p.blue, italic = true },
	Error = { fg = p.orange },
	Todo = { fg = p.plum },

	-- Treesitter
	["@boolean"] = { fg = p.magenta, italic = true },
	["@constructor"] = { fg = p.gray5 },
	["@constructor.javascript"] = { fg = p.red },
	["@constant.builtin"] = { fg = p.plum },
	["@keyword.import"] = { fg = p.red },
	["@property"] = { fg = p.text },
	["@punctuation"] = { fg = p.gray7 },
	["@punctuation.bracket"] = { fg = p.gray5 },
	["@punctuation.special"] = { fg = p.gray7 },
	["@string.documentation"] = { fg = p.green },
	["@string.escape"] = { fg = p.magenta },
	["@string.special.url"] = { fg = "#809388", underline = true },
	["@tag"] = { fg = p.red },
	["@tag.attribute"] = { fg = p.periwinkle },
	["@tag.delimiter"] = { fg = p.gray7 },
	["@type.builtin"] = { fg = p.magenta },
	["@variable"] = { fg = p.text },
	["@variable.builtin"] = { fg = p.purple },
	["@variable.parameter"] = { fg = p.text },
	["@markup.heading"] = { fg = p.text, bold = true },
	["@markup.strong"] = { fg = p.text, bold = true },
	["@markup.italic"] = { fg = p.magenta, italic = true },
	["@markup.link"] = { fg = p.link, underline = true },
	["@markup.link.label"] = { fg = p.link },
	["@markup.list"] = { fg = p.text },
	["@markup.list.checked"] = { fg = p.indigo },
	["@markup.list.checked.markdown"] = { fg = p.green },
	["@markup.raw.delimiter"] = { fg = p.text },
	["@markup.quote"] = { fg = p.comment, italic = true },

	-- LSP
	["@lsp.type.boolean"] = { link = "@boolean" },
	["@lsp.type.builtinType"] = { link = "@type.builtin" },
	["@lsp.type.escapeSequence"] = { link = "@string.escape" },
	["@lsp.type.formatSpecifier"] = { link = "@punctuation.special" },
	["@lsp.type.interface"] = { fg = p.plum },
	["@lsp.type.interface.cs"] = { fg = "#c799b6" },
	["@lsp.type.class.dart"] = { fg = p.magenta, bold = true },
	["@lsp.type.macro"] = { fg = p.magenta },
	["@lsp.type.namespace"] = { fg = p.text },
	["@lsp.type.namespace.cs"] = { fg = "#e8879d" },
	["@lsp.type.selfKeyword"] = { link = "@variable.builtin" },
	["@lsp.type.typeAlias"] = { link = "@type.definition" },
	["@lsp.type.unresolvedReference"] = { undercurl = true },
	["@lsp.mod.constructor.dart"] = { fg = p.text },
	["@lsp.mod.readonly"] = { link = "@constant" },
	["@lsp.typemod.class.defaultLibrary"] = { link = "@type.builtin" },
	["@lsp.typemod.class.public.java"] = { fg = p.jade, bold = true },
	["@lsp.typemod.enum.defaultLibrary"] = { link = "@type.builtin" },
	["@lsp.typemod.enumMember.defaultLibrary"] = { link = "@constant.builtin" },
	["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
	["@lsp.typemod.function.readonly"] = { fg = p.blue },
	["@lsp.typemod.keyword.async"] = { link = "@keyword.coroutine" },
	["@lsp.typemod.macro.defaultLibrary"] = { link = "@function.builtin" },
	["@lsp.typemod.method.defaultLibrary"] = { link = "@function.builtin" },
	["@lsp.typemod.operator.injected"] = { link = "@operator" },
	["@lsp.typemod.parameter.label.dart"] = { fg = p.magenta },
	["@lsp.typemod.property"] = { fg = p.text },
	["@lsp.typemod.string.injected"] = { link = "@string" },
	["@lsp.typemod.type.defaultLibrary"] = { fg = p.purple },
	["@lsp.typemod.variable.declaration"] = { fg = p.text },
	["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
	["@lsp.typemod.variable.injected"] = { link = "@variable" },
	LspInlayHint = { fg = "#a8a6ac", italic = true },
	LspReferenceText = { fg = p.purple, underline = true },
	LspReferenceRead = { fg = p.purple, underline = true },
	LspReferenceWrite = { fg = p.purple, underline = true },
	LspSignatureActiveParameter = { fg = p.plum, bold = true },

	-- Diagnostics
	DiagnosticOk = { fg = p.green },
	DiagnosticError = { fg = p.red },
	DiagnosticWarn = { fg = p.orange },
	DiagnosticInfo = { fg = p.purple },
	DiagnosticHint = { fg = p.cyan },
	DiagnosticSignHint = { fg = p.text },
	DiagnosticVirtualTextError = { fg = p.rose },
	DiagnosticUnnecessary = { fg = p.comment, undercurl = true },
	DiagnosticUnderlineError = { fg = p.red, underline = true },
	DiagnosticUnderlineWarn = { fg = p.orange, underline = true },
	DiagnosticUnderlineInfo = { fg = p.purple, underline = true },
	DiagnosticUnderlineHint = { fg = p.cyan, underline = true },

	-- blink.cmp
	BlinkCmpMenu = { fg = p.fg },
	BlinkCmpMenuBorder = { fg = p.text },
	BlinkCmpMenuSelection = { fg = p.text, bg = p.selection },
	BlinkCmpDoc = { fg = p.fg },
	BlinkCmpDocBorder = { fg = p.border },
	BlinkCmpDocSeparator = { fg = p.gray6 },
	BlinkCmpSignatureHelp = { fg = p.fg },
	BlinkCmpSignatureHelpBorder = { fg = p.border },

	-- nvim-dap
	DapBreakpoint = { fg = p.coral },
	DapBreakpointRejected = { fg = p.rose },
	DapLogPoint = { fg = p.indigo },
	DapStopped = { fg = p.indigo, bg = p.navy },
	DapUIUnavailableNC = { fg = p.text },

	-- flash.nvim
	FlashLabel = { fg = p.white, bg = p.indigo, bold = true },
	FlashBackdrop = { fg = p.gray4 },
	FlashMatch = { fg = p.purple },
	FlashCurrent = { fg = p.cyan },
	FlashPrompt = { bg = "#131314" },

	-- gitsigns.nvim
	GitSignsAdd = { fg = p.green },
	GitSignsChange = { fg = p.plum },
	GitSignsDelete = { fg = p.red },

	-- lazy.nvim
	LazyDimmed = { fg = p.gray6 },

	-- mason.nvim
	MasonHeader = { fg = p.fg, bold = true },
	MasonHeaderSecondary = { fg = p.fg, bold = true },
	MasonHeading = { fg = p.magenta, bold = true },
	MasonHighlight = { fg = p.green },
	MasonHighlightBlock = { bg = p.green, bold = true },
	MasonHighlightBlockBold = { bg = p.blue, bold = true },
	MasonHighlightSecondary = { fg = p.magenta },
	MasonHighlightBlockSecondary = { fg = p.red, bg = p.blue },
	MasonHighlightBlockBoldSecondary = { bg = p.fg, bold = true },
	MasonLink = { fg = p.cyan },
	MasonMuted = { fg = p.gray7 },
	MasonMutedBlock = { fg = p.gray5, bold = true },
	MasonMutedBlockBold = { bg = p.plum, bold = true },
	MasonError = { fg = p.red },
	MasonWarning = { fg = p.plum },

	-- render-markdown.nvim
	RenderMarkdownBullet = { fg = p.cyan },
	RenderMarkdownTableHead = { fg = p.gray5 },
	RenderMarkdownTableRow = { fg = p.gray5 },

	-- snacks.nvim
	SnacksIndent = { fg = p.gray3 },
	SnacksIndentScope = { fg = p.gray4 },
	SnacksDashboardHeader = { fg = p.purple },
	SnacksDashboardDesc = { fg = p.gray7 },
	SnacksDashboardKey = { fg = p.magenta, bold = true },
	SnacksDashboardIcon = { fg = p.gray7 },
	SnacksDashboardFooter = { fg = p.purple, italic = true },
	SnacksDashboardSpecial = { fg = "#766396", bold = true, italic = true },
}

local kinds = {
	[p.text] = { "Text", "Module", "Unit", "File", "Reference", "Folder", "Operator" },
	[p.lilac] = { "Method", "Function" },
	[p.magenta] = { "Constructor", "Value", "Keyword", "Color", "Constant", "Event" },
	[p.indigo] = { "Field", "Variable", "Property", "Snippet", "EnumMember" },
	[p.gold] = { "Class", "Interface", "Enum", "Struct", "TypeParameter" },
}
for color, names in pairs(kinds) do
	for _, name in ipairs(names) do
		groups["BlinkCmpKind" .. name] = { fg = color }
	end
end

for _, name in ipairs({ "PlayPause", "Restart", "Stop", "StepOver", "StepInto", "StepBack", "StepOut" }) do
	groups["DapUI" .. name .. "NC"] = {}
end

-- `false` is a heading level without a color of its own.
for level, color in ipairs({ p.red, p.purple, p.blue, false, p.orange, p.green }) do
	groups["RenderMarkdownH" .. level] = { fg = color or nil, bold = true }
	groups["RenderMarkdownH" .. level .. "Bg"] = { fg = color or nil }
end

for name, opts in pairs(groups) do
	vim.api.nvim_set_hl(0, name, opts)
end

-- stylua: ignore
local terminal = {
	p.black, p.red, p.green, p.plum, p.blue, p.purple, p.cyan, p.fg,
	"#383739", "#766b75", "#809388", "#665a70", "#747083", "#766396", "#7a9196", p.fg,
}
for i, color in ipairs(terminal) do
	vim.g["terminal_color_" .. i - 1] = color
end
