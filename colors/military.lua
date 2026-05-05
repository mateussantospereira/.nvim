vim.o.background = "dark"
vim.g.colors_name = "military"

local palette = {
  [22] = "#005f00",
  [31] = "#0087af",
  [52] = "#5f0000",
  [65] = "#5f875f",
  [67] = "#5f87af",
  [68] = "#5f87d7",
  [74] = "#5faf00",
  [88] = "#870000",
  [94] = "#875f00",
  [109] = "#87afaf",
  [111] = "#87afff",
  [112] = "#87d700",
  [119] = "#87ff5f",
  [124] = "#af0000",
  [130] = "#af5f00",
  [131] = "#af5f5f",
  [137] = "#af875f",
  [138] = "#af8787",
  [142] = "#afaf00",
  [145] = "#afafaf",
  [148] = "#afd700",
  [150] = "#afd787",
  [152] = "#afd7d7",
  [154] = "#afff00",
  [155] = "#afff5f",
  [160] = "#d70000",
  [166] = "#d75f00",
  [172] = "#d78700",
  [173] = "#d7875f",
  [179] = "#d7af5f",
  [180] = "#d7af87",
  [187] = "#d7d7af",
  [190] = "#d7ff00",
  [202] = "#ff5f00",
  [208] = "#ff8700",
  [214] = "#ffaf00",
  [215] = "#ffaf5f",
  [220] = "#ffd700",
  [221] = "#ffd75f",
  [227] = "#ffff5f",
  [228] = "#ffff87",
  [231] = "#ffffff",
  [232] = "#080808",
  [233] = "#121212",
  [234] = "#1c1c1c",
  [235] = "#262626",
  [236] = "#303030",
  [237] = "#3a3a3a",
  [238] = "#444444",
  [239] = "#4e4e4e",
  [240] = "#585858",
  [242] = "#6c6c6c",
  [243] = "#767676",
  [244] = "#808080",
  [245] = "#8a8a8a",
  [246] = "#949494",
  [247] = "#9e9e9e",
  [248] = "#a8a8a8",
  [249] = "#b2b2b2",
  [250] = "#bcbcbc",
  [252] = "#d0d0d0",
  [253] = "#dadada",
  [255] = "#eeeeee",
}

local function hex(v)
  if v == "" or v == nil then
    return "NONE"
  end
  return palette[v] or "NONE"
end

local function attrs(spec)
  local out = {}
  if not spec or spec == "" or spec == "NONE" then
    return out
  end

  for flag in string.gmatch(spec, "[^,]+") do
    if flag == "bold" then
      out.bold = true
    elseif flag == "underline" then
      out.underline = true
    elseif flag == "reverse" then
      out.reverse = true
    elseif flag == "italic" then
      out.italic = true
    end
  end

  return out
end

local groups = {
  Normal = { 231, "", "" },
  Visual = { 240, 253, "" },
  Cursor = { "", "", "" },
  lCursor = { "", "", "" },
  CursorLine = { "", 236, "" },
  CursorLineNr = { 231, 240, "" },
  CursorColumn = { 231, 237, "" },
  Folded = { 249, 234, "" },
  FoldColumn = { 243, 234, "" },
  SignColumn = { 231, 233, "bold" },
  ColorColumn = { "", 233, "" },
  StatusLine = { 231, 236, "bold" },
  StatusLineNC = { 244, 232, "" },
  StatusLineTerm = { 232, 248, "bold" },
  StatusLineTermNC = { 244, 232, "" },
  LineNr = { 248, 235, "" },
  VertSplit = { 240, "", "" },
  WinSeparator = { 240, "", "" },
  WildMenu = { 234, 231, "" },
  Directory = { 154, "", "" },
  Underlined = { 130, "", "underline" },
  Question = { 74, "", "bold" },
  MoreMsg = { 214, "", "bold" },
  WarningMsg = { 202, "", "bold" },
  ErrorMsg = { 196, "", "bold" },
  Comment = { 243, "", "" },
  vimCommentTitleLeader = { 250, "", "" },
  vimCommentTitle = { 250, "", "" },
  vimCommentString = { 245, "", "" },
  TabLine = { 231, 238, "" },
  TabLineSel = { 255, "", "bold" },
  TabLineFill = { 240, 238, "" },
  TabLineNumber = { 160, 238, "bold" },
  TabLineClose = { 245, 238, "bold" },
  SpellCap = { 231, 31, "bold" },
  SpecialKey = { 239, "", "" },
  NonText = { 88, "", "" },
  MatchParen = { 231, 142, "bold" },
  Constant = { 137, "", "bold" },
  Special = { 150, "", "" },
  Identifier = { 173, "", "bold" },
  Statement = { 190, "", "bold" },
  PreProc = { 247, "", "" },
  Type = { 111, "", "bold" },
  String = { 155, "", "" },
  Number = { 221, "", "" },
  Define = { 173, "", "" },
  Error = { 208, 124, "" },
  Function = { 179, "", "" },
  Conditional = { 190, "", "bold" },
  Include = { 173, "", "" },
  PreCondit = { 173, "", "" },
  Keyword = { 173, "", "" },
  Search = { 231, 131, "" },
  Title = { 231, "", "" },
  Delimiter = { 246, "", "" },
  StorageClass = { 187, "", "" },
  Operator = { 180, "", "" },
  Todo = { 228, 94, "bold" },
  Pmenu = { 249, 238, "" },
  PmenuSel = { 255, 245, "" },
  PmenuSbar = { 253, 248, "" },
  CocSearch = { 148, "", "" },
  CocMenuSel = { "", 237, "" },
  CocFloating = { "", 234, "" },
  phpEOL = { 245, "", "" },
  phpStringDelim = { 94, "", "" },
  phpDelimiter = { 160, "", "" },
  phpFunctions = { 221, "", "bold" },
  phpBoolean = { 172, "", "bold" },
  phpOperator = { 215, "", "" },
  phpMemberSelector = { 138, "", "bold" },
  phpParent = { 227, "", "" },
  PHPClassTag = { 253, "", "" },
  PHPInterfaceTag = { 253, "", "" },
  PHPFunctionTag = { 222, "", "bold" },
  pythonDocString = { 240, 233, "" },
  pythonDocStringTitle = { 245, 233, "" },
  pythonRun = { 65, "", "" },
  pythonBuiltinObj = { 67, "", "bold" },
  pythonSelf = { 250, "", "bold" },
  pythonFunction = { 179, "", "bold" },
  pythonClass = { 221, "", "bold" },
  pythonExClass = { 130, "", "" },
  pythonException = { 130, "", "bold" },
  pythonOperator = { 190, "", "" },
  pythonPreCondit = { 152, "", "bold" },
  pythonDottedName = { 166, "", "" },
  pythonDecorator = { 124, "", "bold" },
  javaScriptComment = { 240, 233, "" },
  javaScriptFunction = { 179, "", "bold" },
  javaScriptKeyword = { 130, "", "bold" },
  javaScriptOperator = { 190, "", "" },
  javaScriptString = { 240, 233, "" },
  javaScriptNumber = { 221, "", "" },
  javaScriptClass = { 221, "", "bold" },
  javaScriptBuiltin = { 67, "", "bold" },
  javaScriptException = { 130, "", "bold" },
  javaScriptIdentifier = { 172, "", "bold" },
  javaScriptDecorator = { 124, "", "bold" },
  javaScriptReserved = { 208, "", "bold" },
  javaScriptNull = { 130, "", "" },
  javaScriptBoolean = { 124, "", "bold" },
  PythonInterfaceTag = { 109, "", "" },
  PythonClassTag = { 221, "", "" },
  PythonFunctionTag = { 109, "", "" },
  PythonVariableTag = { 253, "", "" },
  PythonMemberTag = { 145, "", "" },
  CTagsImport = { 109, "", "" },
  CTagsClass = { 221, "", "" },
  CTagsFunction = { 109, "", "" },
  CTagsGlobalVariable = { 253, "", "" },
  CTagsMember = { 145, "", "" },
  xmlTag = { 252, "", "" },
  xmlTagName = { 119, "", "" },
  xmlEndTag = { 252, "", "" },
  htmlLink = { 231, "", "underline" },
  cssImportant = { 166, "", "bold" },
  DiffAdd = { 112, 22, "" },
  DiffChange = { 220, 94, "" },
  DiffDelete = { 160, "", "" },
  DiffText = { 220, 94, "reverse,bold" },
  diffLine = { 68, "", "bold" },
  diffFile = { 242, "", "" },
  diffNewFile = { 242, "", "" },
}

vim.cmd.highlight("clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd.syntax("reset")
end

for group, spec in pairs(groups) do
  local hl = attrs(spec[3])
  hl.fg = hex(spec[1])
  hl.bg = hex(spec[2])
  vim.api.nvim_set_hl(0, group, hl)
end

local links = {
  htmlTag = "xmlTag",
  htmlTagName = "xmlTagName",
  htmlEndTag = "xmlEndTag",
  phpCommentTitle = "vimCommentTitle",
  phpDocTags = "vimCommentString",
  phpDocParam = "vimCommentTitle",
  diffAdded = "DiffAdd",
  diffChanged = "DiffChange",
  diffRemoved = "DiffDelete",
}

for group, target in pairs(links) do
  vim.api.nvim_set_hl(0, group, { link = target })
end
