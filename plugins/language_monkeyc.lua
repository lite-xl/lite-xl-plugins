-- mod-version:3
local syntax = require "core.syntax"

-- monkeyc syntax highlighting for lite(-xl)
-- see https://developer.garmin.com/connect-iq/reference-guides/monkey-c-reference/
-- and language_java.lua

syntax.add {
  name = "MonkeyC",
  files = { "%.mc$", "%.mciq$" },
  comment = "//",
  block_comment = { "/*", "*/" },
  patterns = {
    { pattern = "//.*",                                           type = "comment"  },
    { pattern = { "/%*", "%*/" },                                 type = "comment"  },
    { pattern = { '"', '"', '\\' },                               type = "string"   },
    { pattern = { "'", "'", '\\' },                               type = "string"   },
    { pattern = "-?0x%x+[lL]?",                                   type = "number"   },
    { pattern = "-?%d+[%d%.eE]*[fFdDlL]?",                        type = "number"   },
    { pattern = "-?%.?%d+[fFdD]?",                                type = "number"   },
    { pattern = "[%+%-=/%*%^%%<>!~|&]",                           type = "operator" },
    { pattern = "[%a_][%w_]*%f[(]",                               type = "function" },
    { pattern = "[A-Z][A-Z_]+",                                   type = "keyword2" },
    { pattern = "[%a_][%w_]*",                                    type = "symbol"   },
  },
  symbols = {
    -- keywords
    ["if"]           = "keyword",
    ["else"]         = "keyword",
    ["while"]        = "keyword",
    ["do"]           = "keyword",
    ["for"]          = "keyword",
    ["switch"]       = "keyword",
    ["case"]         = "keyword",
    ["default"]      = "keyword",
    ["return"]       = "keyword",
    ["break"]        = "keyword",
    ["continue"]     = "keyword",
    ["new"]          = "keyword",
    ["var"]          = "keyword",
    ["const"]        = "keyword",
    ["function"]     = "keyword",
    ["class"]        = "keyword",
    ["module"]       = "keyword",
    ["enum"]         = "keyword",
    ["extends"]      = "keyword",
    ["typedef"]      = "keyword",
    ["interface"]    = "keyword",
    ["public"]       = "keyword",
    ["protected"]    = "keyword",
    ["private"]      = "keyword",
    ["hidden"]       = "keyword",
    ["static"]       = "keyword",
    ["self"]         = "keyword",
    ["me"]           = "keyword",
    ["try"]          = "keyword",
    ["catch"]        = "keyword",
    ["finally"]      = "keyword",
    ["throw"]        = "keyword",
    ["import"]       = "keyword",
    ["using"]        = "keyword",
    ["as"]           = "keyword",
    ["instanceof"]   = "keyword",
    ["has"]          = "keyword",
    ["and"]          = "keyword",
    ["or"]           = "keyword",

    -- types
    ["Boolean"]      = "keyword2",
    ["Char"]         = "keyword2",
    ["Number"]       = "keyword2",
    ["Long"]         = "keyword2",
    ["Float"]        = "keyword2",
    ["Double"]       = "keyword2",
    ["String"]       = "keyword2",
    ["Symbol"]       = "keyword2",
    ["Object"]       = "keyword2",
    ["Method"]       = "keyword2",
    ["Array"]        = "keyword2",
    ["ByteArray"]    = "keyword2",
    ["Dictionary"]   = "keyword2",
    ["Void"]         = "keyword2",

    -- literals
    ["true"]         = "literal",
    ["false"]        = "literal",
    ["null"]         = "literal",
    ["NaN"]          = "literal",
  }
}

