local M = {}

-- warm, light "paper" palette: ink on parchment
M.palette = {
  none           = "NONE",

  -- Base
  background     = "#EDE4D0", -- parchment
  foreground     = "#493D2D", -- ink
  primary        = "#493D2D",
  secondary      = "#7D6236",

  -- Syntax
  comment        = "#93836B",
  string         = "#596B3D",
  keyword        = "#95523B",
  func           = "#7D6236",
  variable       = "#493D2D",
  constant       = "#946B40",
  number         = "#946B40",
  boolean        = "#95523B",
  type           = "#536B69",
  operator       = "#75654D",
  punctuation    = "#75654D",
  identifier     = "#493D2D",

  -- Interface
  cursor         = "#8E897D", -- pencil
  cursor_text    = "#282621",
  graphite       = "#55524C",
  cursorline     = "#E4D9C1",
  selection      = "#D8C9AC",
  border         = "#C8B99D",
  line_number    = "#A69880",
  active_line    = "#7D6236",
  background_alt = "#E4D9C1",
  background_dim = "#DED2B8",

  -- Diagnostics
  error          = "#A04438",
  warning        = "#A17A32",
  info           = "#536B69",
  hint           = "#7B8560",

  -- Git
  added          = "#596B3D",
  modified       = "#A17A32",
  removed        = "#A04438",

  -- subtle tinted backgrounds for diffs
  added_bg       = "#DCDDBF",
  modified_bg    = "#E6D6B2",
  removed_bg     = "#E8CDBB",
}

local p = M.palette

M.theme = {
  -- UI Core
  primary_bg     = p.background,
  secondary_bg   = p.background_alt,
  float_bg       = p.background_alt,
  panel_bg       = p.background_dim,
  border         = p.border,

  -- Foreground / Text
  primary_fg     = p.foreground,
  muted_fg       = p.comment,
  subtle_fg      = p.line_number,

  -- Accent Roles
  accent         = p.secondary,
  info           = p.info,
  hint           = p.hint,
  warning        = p.warning,
  error          = p.error,
  success        = p.added,

  -- Diffs
  diff_add       = p.added,
  diff_change    = p.modified,
  diff_delete    = p.removed,

  -- UI Components
  selection_bg   = p.selection,
  line_nr        = p.line_number,
  line_nr_cursor = p.active_line,
  search_bg      = p.warning,
  search_fg      = p.background,

  -- Menu
  menu_fg        = p.foreground,
  menu_bg        = p.background_dim,
  menu_sel_bg    = p.selection,
}

local t = M.theme

M.highlight_groups = {
  -- Core UI
  Normal = { fg = p.foreground, bg = p.background, },
  NormalNC = { fg = p.foreground, bg = p.background, },
  NormalFloat = { fg = p.foreground, bg = t.float_bg, },
  FloatBorder = { fg = p.border, bg = t.float_bg, },
  FloatTitle = { fg = p.secondary, bg = t.float_bg, bold = true, },
  Cursor = { fg = p.cursor_text, bg = p.cursor, },
  lCursor = { fg = p.cursor_text, bg = p.cursor, },
  CursorLine = { bg = p.cursorline, },
  CursorColumn = { bg = p.cursorline, },
  CursorLineNr = { fg = p.active_line, bold = true, },
  ColorColumn = { bg = p.background_alt, },
  LineNr = { fg = p.line_number, },
  LineNrAbove = { fg = p.line_number, },
  LineNrBelow = { fg = p.line_number, },
  SignColumn = { fg = p.line_number, bg = p.none, },
  FoldColumn = { fg = p.line_number, bg = p.none, },
  Folded = { fg = p.comment, bg = p.background_dim, },
  EndOfBuffer = { fg = p.background_dim, },
  NonText = { fg = p.border, },
  Whitespace = { fg = p.border, },
  SpecialKey = { fg = p.border, },
  Conceal = { fg = p.comment, },
  Directory = { fg = p.secondary, bold = true, },
  Title = { fg = p.secondary, bold = true, },
  Visual = { bg = p.selection, },
  VisualNOS = { bg = p.selection, },
  WinSeparator = { fg = p.border, },
  VertSplit = { fg = p.border, },
  MatchParen = { fg = p.keyword, bg = p.selection, bold = true, },

  Search = { fg = p.foreground, bg = p.modified_bg, },
  IncSearch = { fg = t.search_fg, bg = t.search_bg, },
  CurSearch = { fg = t.search_fg, bg = t.search_bg, bold = true, },
  Substitute = { fg = p.background, bg = p.error, },
  QuickFixLine = { bg = p.selection, bold = true, },

  ModeMsg = { fg = p.foreground, bold = true, },
  MoreMsg = { fg = p.string, },
  Question = { fg = p.secondary, },
  ErrorMsg = { fg = p.error, bold = true, },
  WarningMsg = { fg = p.warning, },

  StatusLine = { fg = p.foreground, bg = p.background_alt, },
  StatusLineNC = { fg = p.comment, bg = p.background_dim, },
  TabLine = { fg = p.comment, bg = p.background_dim, },
  TabLineFill = { bg = p.background_dim, },
  TabLineSel = { fg = p.foreground, bg = p.background, bold = true, },
  WinBar = { fg = p.foreground, bg = p.background, bold = true, },
  WinBarNC = { fg = p.comment, bg = p.background, },

  Pmenu = { fg = t.menu_fg, bg = t.menu_bg, },
  PmenuSel = { fg = p.foreground, bg = t.menu_sel_bg, bold = true, },
  PmenuKind = { fg = p.type, bg = t.menu_bg, },
  PmenuKindSel = { fg = p.type, bg = t.menu_sel_bg, },
  PmenuExtra = { fg = p.comment, bg = t.menu_bg, },
  PmenuExtraSel = { fg = p.comment, bg = t.menu_sel_bg, },
  PmenuMatch = { fg = p.keyword, bg = t.menu_bg, bold = true, },
  PmenuMatchSel = { fg = p.keyword, bg = t.menu_sel_bg, bold = true, },
  PmenuSbar = { bg = t.menu_bg, },
  PmenuThumb = { bg = p.border, },
  WildMenu = { fg = p.foreground, bg = p.selection, },

  SpellBad = { sp = p.error, undercurl = true, },
  SpellCap = { sp = p.warning, undercurl = true, },
  SpellLocal = { sp = p.info, undercurl = true, },
  SpellRare = { sp = p.hint, undercurl = true, },

  -- Syntax
  Comment = { fg = p.comment, italic = true, },
  Constant = { fg = p.constant, },
  String = { fg = p.string, },
  Character = { fg = p.string, },
  Number = { fg = p.number, },
  Float = { fg = p.number, },
  Boolean = { fg = p.boolean, },
  Identifier = { fg = p.identifier, },
  Function = { fg = p.func, },
  Statement = { fg = p.keyword, },
  Conditional = { fg = p.keyword, },
  Repeat = { fg = p.keyword, },
  Label = { fg = p.keyword, },
  Operator = { fg = p.operator, },
  Keyword = { fg = p.keyword, },
  Exception = { fg = p.keyword, },
  PreProc = { fg = p.secondary, },
  Include = { fg = p.keyword, },
  Define = { fg = p.keyword, },
  Macro = { fg = p.constant, },
  PreCondit = { fg = p.keyword, },
  Type = { fg = p.type, },
  StorageClass = { fg = p.keyword, },
  Structure = { fg = p.type, },
  Typedef = { fg = p.type, },
  Special = { fg = p.secondary, },
  SpecialChar = { fg = p.constant, },
  Tag = { fg = p.keyword, },
  Delimiter = { fg = p.punctuation, },
  SpecialComment = { fg = p.comment, bold = true, },
  Debug = { fg = p.warning, },
  Underlined = { underline = true, },
  Ignore = { fg = p.none, },
  Error = { fg = p.error, bold = true, },
  Todo = { fg = p.background, bg = p.secondary, bold = true, },

  -- Treesitter
  ["@variable"] = { fg = p.variable, },
  ["@variable.builtin"] = { fg = p.keyword, italic = true, },
  ["@variable.parameter"] = { fg = p.variable, italic = true, },
  ["@variable.member"] = { fg = p.variable, },
  ["@property"] = { fg = p.variable, },
  ["@constant"] = { fg = p.constant, },
  ["@constant.builtin"] = { fg = p.boolean, },
  ["@module"] = { fg = p.type, },
  ["@string"] = { fg = p.string, },
  ["@string.escape"] = { fg = p.constant, },
  ["@string.special"] = { fg = p.constant, },
  ["@character"] = { fg = p.string, },
  ["@number"] = { fg = p.number, },
  ["@boolean"] = { fg = p.boolean, },
  ["@type"] = { fg = p.type, },
  ["@type.builtin"] = { fg = p.type, italic = true, },
  ["@attribute"] = { fg = p.secondary, },
  ["@function"] = { fg = p.func, },
  ["@function.builtin"] = { fg = p.func, italic = true, },
  ["@function.call"] = { fg = p.func, },
  ["@function.method"] = { fg = p.func, },
  ["@function.method.call"] = { fg = p.func, },
  ["@constructor"] = { fg = p.type, },
  ["@operator"] = { fg = p.operator, },
  ["@keyword"] = { fg = p.keyword, },
  ["@keyword.function"] = { fg = p.keyword, },
  ["@keyword.return"] = { fg = p.keyword, bold = true, },
  ["@punctuation"] = { fg = p.punctuation, },
  ["@punctuation.bracket"] = { fg = p.punctuation, },
  ["@punctuation.delimiter"] = { fg = p.punctuation, },
  ["@punctuation.special"] = { fg = p.operator, },
  ["@comment"] = { fg = p.comment, italic = true, },
  ["@tag"] = { fg = p.keyword, },
  ["@tag.attribute"] = { fg = p.secondary, },
  ["@tag.delimiter"] = { fg = p.punctuation, },
  ["@markup.heading"] = { fg = p.secondary, bold = true, },
  ["@markup.strong"] = { bold = true, },
  ["@markup.italic"] = { italic = true, },
  ["@markup.link"] = { fg = p.type, underline = true, },
  ["@markup.raw"] = { fg = p.string, },
  ["@markup.list"] = { fg = p.keyword, },

  -- LSP semantic tokens
  ["@lsp.type.parameter"] = { link = "@variable.parameter", },
  ["@lsp.type.property"] = { link = "@property", },
  ["@lsp.type.namespace"] = { link = "@module", },

  -- Diagnostics
  DiagnosticOk = { fg = t.success, },
  DiagnosticHint = { fg = t.hint, },
  DiagnosticInfo = { fg = t.info, },
  DiagnosticWarn = { fg = t.warning, },
  DiagnosticError = { fg = t.error, },

  DiagnosticSignOk = { fg = t.success, },
  DiagnosticSignHint = { fg = t.hint, },
  DiagnosticSignInfo = { fg = t.info, },
  DiagnosticSignWarn = { fg = t.warning, },
  DiagnosticSignError = { fg = t.error, },

  DiagnosticVirtualTextOk = { fg = t.success, italic = true, },
  DiagnosticVirtualTextHint = { fg = t.hint, italic = true, },
  DiagnosticVirtualTextInfo = { fg = t.info, italic = true, },
  DiagnosticVirtualTextWarn = { fg = t.warning, italic = true, },
  DiagnosticVirtualTextError = { fg = t.error, italic = true, },

  DiagnosticUnderlineOk = { sp = t.success, undercurl = true, },
  DiagnosticUnderlineHint = { sp = t.hint, undercurl = true, },
  DiagnosticUnderlineInfo = { sp = t.info, undercurl = true, },
  DiagnosticUnderlineWarn = { sp = t.warning, undercurl = true, },
  DiagnosticUnderlineError = { sp = t.error, undercurl = true, },

  -- Git / Diff
  Added = { fg = p.added, },
  Changed = { fg = p.modified, },
  Removed = { fg = p.removed, },
  DiffAdd = { bg = p.added_bg, },
  DiffAdded = { fg = p.added, },
  DiffChange = { bg = p.modified_bg, },
  DiffText = { bg = p.selection, bold = true, },
  DiffDelete = { fg = p.removed, bg = p.removed_bg, },
  DiffRemoved = { fg = p.removed, },
  DiffLine = { fg = p.type, },

  GitSignsAdd = { fg = p.added, },
  GitSignsChange = { fg = p.modified, },
  GitSignsDelete = { fg = p.removed, },

  -- Telescope
  TelescopeNormal = { fg = p.foreground, bg = t.float_bg, },
  TelescopeBorder = { fg = p.border, bg = t.float_bg, },
  TelescopeTitle = { fg = p.secondary, bold = true, },
  TelescopeSelection = { fg = p.foreground, bg = p.selection, },
  TelescopeSelectionCaret = { fg = p.keyword, bg = p.selection, },
  TelescopeMatching = { fg = p.keyword, bold = true, },
  TelescopePromptPrefix = { fg = p.secondary, },

  -- NeoTree
  NeoTreeNormal = { fg = p.foreground, bg = p.background, },
  NeoTreeNormalNC = { fg = p.foreground, bg = p.background, },
  NeoTreeDirectoryIcon = { fg = p.secondary, },
  NeoTreeDirectoryName = { fg = p.foreground, },
  NeoTreeRootName = { fg = p.secondary, bold = true, },
  NeoTreeModified = { fg = p.modified, },
  NeoTreeGitAdded = { fg = t.diff_add, },
  NeoTreeGitModified = { fg = t.diff_change, },
  NeoTreeGitDeleted = { fg = t.diff_delete, },
  NeoTreeGitRenamed = { fg = p.constant, },
  NeoTreeGitUntracked = { fg = p.hint, },
  NeoTreeGitUnstaged = { fg = p.warning, },
  NeoTreeGitStaged = { fg = p.added, },
  NeoTreeGitIgnored = { fg = p.line_number, },
  NeoTreeGitConflict = { fg = p.error, bold = true, },

  -- NvimTree / Netrw
  NvimTreeFolderIcon = { fg = p.secondary, },
  netrwMarkFile = { fg = p.keyword, },
}

M.lualine = {
  theme = {
    normal = {
      a = { bg = p.graphite, fg = p.background, gui = "bold" },
      b = { bg = p.background_dim, fg = p.foreground },
      c = { bg = p.background_alt, fg = p.foreground },
    },
    insert = {
      a = { bg = p.graphite, fg = p.background, gui = "bold" },
      b = { bg = p.background_dim, fg = p.foreground },
      c = { bg = p.background_alt, fg = p.foreground },
    },
    visual = {
      a = { bg = p.graphite, fg = p.background, gui = "bold" },
      b = { bg = p.background_dim, fg = p.foreground },
      c = { bg = p.background_alt, fg = p.foreground },
    },
    replace = {
      a = { bg = p.graphite, fg = p.background, gui = "bold" },
      b = { bg = p.background_dim, fg = p.foreground },
      c = { bg = p.background_alt, fg = p.foreground },
    },
    command = {
      a = { bg = p.graphite, fg = p.background, gui = "bold" },
      b = { bg = p.background_dim, fg = p.foreground },
      c = { bg = p.background_alt, fg = p.foreground },
    },
    inactive = {
      a = { bg = p.background_dim, fg = p.comment, gui = "bold" },
      b = { bg = p.background_dim, fg = p.comment },
      c = { bg = p.background_dim, fg = p.comment },
    },
  },
  components = {
    lualine_a = { "mode" },
    lualine_b = {
      { "branch", icon = " " },
      {
        "diff",
        colored = true,
        diff_color = {
          added = { fg = p.added, bg = p.background_dim, },
          modified = { fg = p.modified, bg = p.background_dim, },
          removed = { fg = p.removed, bg = p.background_dim, },
        },
      },
    },
    lualine_c = {
      {
        "diagnostics",
        diagnostics_color = {
          error = { fg = t.error, bg = p.background_alt, },
          warn = { fg = t.warning, bg = p.background_alt, },
          info = { fg = t.info, bg = p.background_alt, },
          hint = { fg = t.hint, bg = p.background_alt, },
        },
      },
      "navic",
    },
    lualine_x = { "encoding", "fileformat", "filetype" },
    lualine_y = {},
    lualine_z = { "location" }
  },
}

return M
