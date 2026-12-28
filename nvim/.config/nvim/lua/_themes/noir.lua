local M = {}

-- Noir: a grey system.
--   1. No pure white. Text uses six even steps; surfaces use two.
--   2. Color means state (git, diffs, diagnostics), never syntax.
--   3. Emphasis comes from tone, not from light blocks.
M.palette = {
  none = "none",
  black = "#000000",

  -- text, brightest to dimmest
  grey_1 = "#e4e4e4",
  grey_2 = "#cccccc",
  grey_3 = "#b4b4b4",
  grey_4 = "#9c9c9c",
  grey_5 = "#848484",
  grey_6 = "#6c6c6c",

  -- surfaces
  grey_7 = "#3c3c3c",
  grey_8 = "#242424",

  -- accents; green and red match kitty's noir theme
  green = "#71daa9",
  red = "#e9636e",
  amber = "#d7b56d",
  green_dark = "#12291f",
  red_dark = "#2e1719",
}

local p = M.palette

M.theme = {
  background = p.black,

  -- text roles
  name = p.grey_1,    -- functions, types, headings, selected items
  text = p.grey_2,    -- variables, body text
  field = p.grey_3,   -- struct fields, properties, directories, icons
  literal = p.grey_4, -- strings, numbers, secondary text
  syntax = p.grey_5,  -- keywords, operators, punctuation, inactive titles
  faint = p.grey_6,   -- comments, line numbers

  -- surface roles
  line = p.grey_7,    -- borders, separators, selected row, matches
  surface = p.grey_8, -- visual selection, title bars

  -- state roles
  success = p.green,
  warn = p.amber,
  error = p.red,
  info = p.grey_4,
  hint = p.grey_5,

  add = p.green,
  remove = p.red,
  modified = p.amber,
  add_bg = p.green_dark,
  remove_bg = p.red_dark,
}

local t = M.theme

M.highlight_groups = {
  -- Editor
  Normal = { fg = t.text },
  Visual = { bg = t.surface },
  Cursor = { fg = t.background, bg = t.text },
  CursorLine = {},
  CursorColumn = { bg = t.surface },
  ColorColumn = { bg = t.surface },
  LineNr = { fg = t.faint },
  CursorLineNr = { fg = t.field },
  SignColumn = { fg = t.syntax },
  FoldColumn = { fg = t.faint },
  Folded = { fg = t.syntax },
  NonText = { fg = t.line },
  SpecialKey = { fg = t.line },
  Conceal = { fg = t.syntax },
  Directory = { fg = t.field },
  Title = { fg = t.name },
  WinSeparator = { fg = t.line },
  MatchParen = { fg = t.name, bg = t.line, bold = true },

  -- Search
  Search = { fg = t.name, bg = t.line },
  CurSearch = { fg = t.background, bg = t.text },
  IncSearch = { fg = t.background, bg = t.text },
  Substitute = { fg = t.background, bg = t.text },
  QuickFixLine = { fg = t.name, bg = t.line },

  -- Floats
  NormalFloat = { fg = t.text, bg = t.background },
  FloatBorder = { fg = t.line, bg = t.background },
  FloatTitle = { fg = t.literal, bg = t.background },
  FloatFooter = { fg = t.faint, bg = t.background },

  -- Bars
  StatusLine = { fg = t.text },
  StatusLineNC = { fg = t.syntax },
  WinBar = { fg = t.name },
  WinBarNC = { fg = t.syntax },
  TabLine = { fg = t.syntax },
  TabLineFill = { fg = t.syntax },
  TabLineSel = { fg = t.name, bg = t.surface },

  -- Menus
  Pmenu = { fg = t.text, bg = t.background },
  PmenuSel = { fg = t.name, bg = t.line },
  PmenuKind = { fg = t.syntax },
  PmenuKindSel = { fg = t.field, bg = t.line },
  PmenuExtra = { fg = t.faint },
  PmenuExtraSel = { fg = t.literal, bg = t.line },
  PmenuMatch = { fg = t.name, underline = true },
  PmenuMatchSel = { fg = t.name, bg = t.line, underline = true },
  PmenuSbar = { bg = t.surface },
  PmenuThumb = { bg = t.line },
  WildMenu = { fg = t.name, bg = t.line },

  -- Messages
  ModeMsg = { fg = t.text },
  MoreMsg = { fg = t.literal },
  Question = { fg = t.text },
  ErrorMsg = { fg = t.error },
  WarningMsg = { fg = t.warn },
  OkMsg = { fg = t.success },

  -- Spelling
  SpellBad = { undercurl = true, sp = t.error },
  SpellCap = { undercurl = true, sp = t.warn },
  SpellLocal = { undercurl = true, sp = t.syntax },
  SpellRare = { undercurl = true, sp = t.syntax },

  -- Syntax: names
  Function = { fg = t.name },
  Tag = { fg = t.name },
  Todo = { fg = t.name },

  -- Syntax: values and data
  Identifier = { fg = t.text },
  Constant = { fg = t.text },
  String = { fg = t.literal },
  Character = { fg = t.literal },
  Number = { fg = t.literal },
  Float = { fg = t.literal },
  Boolean = { fg = t.literal },

  -- Syntax: scaffolding
  -- Vim's regex syntax uses these three for `int`, `struct` and `typedef`;
  -- user-defined types arrive as @type (treesitter and LSP)
  Type = { fg = t.syntax },
  Structure = { fg = t.syntax },
  Typedef = { fg = t.syntax },
  Statement = { fg = t.syntax },
  Keyword = { fg = t.syntax },
  Conditional = { fg = t.syntax },
  Repeat = { fg = t.syntax },
  Label = { fg = t.syntax },
  StorageClass = { fg = t.syntax },
  PreProc = { fg = t.syntax },
  Include = { fg = t.syntax },
  Define = { fg = t.syntax },
  Operator = { fg = t.syntax },
  Delimiter = { fg = t.syntax },
  Special = { fg = t.syntax },
  SpecialChar = { fg = t.syntax },
  Comment = { fg = t.faint },
  Error = { fg = t.error },

  -- Regex syntax groups whose default link is wrong for this system
  cConstant = { fg = t.literal }, -- NULL, EXIT_FAILURE
  javaScriptBraces = { fg = t.syntax },
  javaScriptFunction = { fg = t.syntax },

  -- Treesitter: only the captures whose default link is wrong for this system.
  -- LSP semantic tokens link to these.
  ["@variable"] = { fg = t.text },
  ["@variable.builtin"] = { fg = t.text },
  ["@variable.parameter"] = { fg = t.text },
  ["@variable.parameter.builtin"] = { fg = t.text },
  ["@variable.member"] = { fg = t.field },
  ["@property"] = { fg = t.field },
  ["@attribute"] = { fg = t.field },
  ["@attribute.builtin"] = { fg = t.field },
  ["@module"] = { fg = t.field },
  ["@module.builtin"] = { fg = t.field },
  ["@constant.builtin"] = { fg = t.literal },
  ["@type"] = { fg = t.name },
  ["@type.definition"] = { fg = t.name },
  ["@type.builtin"] = { fg = t.syntax },
  ["@function.builtin"] = { fg = t.name },
  ["@constructor"] = { fg = t.name },
  ["@constructor.lua"] = { fg = t.syntax }, -- table braces
  ["@string.escape"] = { fg = t.syntax },
  ["@punctuation"] = { fg = t.syntax },
  ["@punctuation.special"] = { fg = t.syntax },
  ["@tag"] = { fg = t.name },
  ["@tag.builtin"] = { fg = t.name },
  ["@tag.attribute"] = { fg = t.field },
  ["@tag.delimiter"] = { fg = t.syntax },

  ["@markup.heading"] = { fg = t.name, bold = true },
  ["@markup.link"] = { fg = t.literal },
  ["@markup.link.label"] = { fg = t.text, underline = true },
  ["@markup.link.url"] = { fg = t.syntax, underline = true },
  ["@markup.raw"] = { fg = t.literal },
  ["@markup.quote"] = { fg = t.literal },
  ["@markup.list"] = { fg = t.syntax },

  ["@comment.error"] = { fg = t.error },
  ["@comment.warning"] = { fg = t.warn },
  ["@comment.note"] = { fg = t.literal },
  ["@comment.todo"] = { fg = t.name },

  -- LSP
  -- cleared so syntax highlighting can tell NULL apart from user-defined macros
  ["@lsp.type.macro"] = {},
  ["@lsp.typemod.macro.declaration"] = { fg = t.name },
  LspReferenceText = { bg = t.surface },
  LspReferenceRead = { bg = t.surface },
  LspReferenceWrite = { bg = t.surface },
  LspInlayHint = { fg = t.faint },
  LspCodeLens = { fg = t.faint },
  LspSignatureActiveParameter = { fg = t.name, bg = t.line },

  -- Diff
  Added = { fg = t.add },
  Removed = { fg = t.remove },
  Changed = { fg = t.modified },
  DiffAdd = { bg = t.add_bg },
  DiffDelete = { fg = t.remove, bg = t.remove_bg },
  DiffChange = { bg = t.surface },
  DiffText = { fg = t.name, bg = t.line },

  -- Diagnostics (Sign and Floating variants link to these)
  DiagnosticOk = { fg = t.success },
  DiagnosticHint = { fg = t.hint },
  DiagnosticInfo = { fg = t.info },
  DiagnosticWarn = { fg = t.warn },
  DiagnosticError = { fg = t.error },
  DiagnosticUnderlineOk = { underline = true, sp = t.success },
  DiagnosticUnderlineHint = { underline = true, sp = t.hint },
  DiagnosticUnderlineInfo = { underline = true, sp = t.info },
  DiagnosticUnderlineWarn = { underline = true, sp = t.warn },
  DiagnosticUnderlineError = { underline = true, sp = t.error },
  DiagnosticDeprecated = { strikethrough = true, sp = t.syntax },
  DiagnosticUnnecessary = { fg = t.faint },

  -- Gitsigns
  GitSignsAdd = { fg = t.add },
  GitSignsChange = { fg = t.modified },
  GitSignsDelete = { fg = t.remove },
  GitSignsCurrentLineBlame = { fg = t.faint },

  -- NeoTree
  -- TitleBar needs both fg and bg, otherwise neo-tree derives it from FloatBorder
  NeoTreeTitleBar = { fg = t.name, bg = t.surface },
  NeoTreeFloatTitle = { fg = t.literal, bg = t.background },
  NeoTreeRootName = { fg = t.name },
  NeoTreeDirectoryIcon = { fg = t.syntax },
  NeoTreeFileName = { fg = t.text },
  NeoTreeFileNameOpened = { fg = t.name },
  NeoTreeCursorLine = { bg = t.surface },
  NeoTreeDimText = { fg = t.faint },
  NeoTreeMessage = { fg = t.faint },
  NeoTreeDotfile = { fg = t.faint },
  NeoTreeFadeText1 = { fg = t.faint },
  NeoTreeFadeText2 = { fg = t.line },
  NeoTreeIndentMarker = { fg = t.line },
  NeoTreeExpander = { fg = t.faint },
  NeoTreeFileStats = { fg = t.faint },
  NeoTreeFileStatsHeader = { fg = t.syntax },
  NeoTreeTabActive = { fg = t.name, bg = t.surface },
  NeoTreeTabInactive = { fg = t.syntax, bg = t.background },
  NeoTreeTabSeparatorActive = { fg = t.surface, bg = t.surface },
  NeoTreeTabSeparatorInactive = { fg = t.background, bg = t.background },
  NeoTreeModified = { fg = t.modified },
  NeoTreeGitAdded = { fg = t.add },
  NeoTreeGitStaged = { fg = t.add },
  NeoTreeGitModified = { fg = t.modified },
  NeoTreeGitRenamed = { fg = t.modified },
  NeoTreeGitUnstaged = { fg = t.modified },
  NeoTreeGitUntracked = { fg = t.syntax },
  NeoTreeGitDeleted = { fg = t.remove },
  NeoTreeGitConflict = { fg = t.remove },

  -- Telescope
  TelescopeBorder = { fg = t.line },
  TelescopeTitle = { fg = t.literal },
  TelescopeSelection = { fg = t.name, bg = t.line },
  TelescopeSelectionCaret = { fg = t.name, bg = t.line },
  TelescopeMatching = { fg = t.name, underline = true },
  TelescopePromptPrefix = { fg = t.syntax },
  TelescopePromptCounter = { fg = t.faint },

  -- Completion
  CmpItemAbbr = { fg = t.text },
  CmpItemAbbrDeprecated = { fg = t.faint, strikethrough = true },
  CmpItemAbbrMatch = { fg = t.name, underline = true },
  CmpItemAbbrMatchFuzzy = { fg = t.name, underline = true },
  CmpItemKind = { fg = t.syntax },
  CmpItemMenu = { fg = t.faint },

  -- Neotest
  NeotestPassed = { fg = t.success },
  NeotestFailed = { fg = t.error },
  NeotestRunning = { fg = t.warn },
  NeotestWatching = { fg = t.warn },
  NeotestSkipped = { fg = t.syntax },
  NeotestAdapterName = { fg = t.name },
  NeotestDir = { fg = t.field },
  NeotestFile = { fg = t.field },
  NeotestNamespace = { fg = t.field },
  NeotestMarked = { fg = t.name },
  NeotestTarget = { fg = t.name },
  NeotestWinSelect = { fg = t.name },
  NeotestIndent = { fg = t.line },
  NeotestExpandMarker = { fg = t.line },

  -- Debugger
  DapBreakpoint = { fg = t.error },
  DapBreakpointCondition = { fg = t.warn },
  DapBreakpointRejected = { fg = t.syntax },
  DapLogPoint = { fg = t.literal },
  DapStopped = { fg = t.success },
}

-- Notifications: border stays quiet, icon and title carry the state
for level, color in pairs({
  ERROR = t.error,
  WARN = t.warn,
  INFO = t.literal,
  DEBUG = t.syntax,
  TRACE = t.syntax,
}) do
  M.highlight_groups["Notify" .. level .. "Border"] = { fg = t.line }
  M.highlight_groups["Notify" .. level .. "Icon"] = { fg = color }
  M.highlight_groups["Notify" .. level .. "Title"] = { fg = color }
end

local lualine_mode = {
  a = { fg = t.background, bg = t.text },
  b = { fg = t.literal, bg = t.background },
  c = { fg = t.literal, bg = t.background },
}

M.lualine = {
  theme = {
    normal = lualine_mode,
    insert = lualine_mode,
    visual = lualine_mode,
    replace = lualine_mode,
    command = lualine_mode,
    inactive = {
      a = { fg = t.syntax, bg = t.background },
      b = { fg = t.syntax, bg = t.background },
      c = { fg = t.syntax, bg = t.background },
    },
  },
  components = {
    lualine_a = { "mode" },
    lualine_b = {
      { "branch", icon = " " },
      {
        "diff",
        colored = true,
        diff_color = {
          added = { fg = t.add, bg = t.background },
          modified = { fg = t.modified, bg = t.background },
          removed = { fg = t.remove, bg = t.background },
        },
      },
      {
        "diagnostics",
        diagnostics_color = {
          error = { fg = t.error, bg = t.background },
          warn = { fg = t.warn, bg = t.background },
          info = { fg = t.info, bg = t.background },
          hint = { fg = t.hint, bg = t.background },
        },
      },
    },
    lualine_c = { "navic" },
    lualine_x = { "encoding", "fileformat", "filetype" },
    lualine_y = {},
    lualine_z = { "location" },
  },
  winbar = {
    lualine_z = { { "filename", path = 1, color = { fg = t.name, bg = t.surface } } },
  },
  inactive_winbar = {
    lualine_z = { { "filename", path = 1, color = { fg = t.syntax, bg = p.none } } },
  },
}

return M
