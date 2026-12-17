-- ============================================================
-- LaTeX delimiter autosnippets (LuaSnip)
--
-- Each snippet expands automatically while typing (no key to accept).
-- It inserts a matching pair of delimiters and puts the cursor between
-- them. If text is visually selected before the trigger, the selection is
-- wrapped inside the pair (via get_visual).
--
-- Triggers (the character before the trigger must not be a letter,
-- so they do not fire at the very start of a line):
--
--   l(    ->  \left( ... \right)
--   l[    ->  \left[ ... \right]
--   l{    ->  \left\{ ... \right\}
--   b(    ->  \big( ... \big)
--   b[    ->  \big[ ... \big]
--   b{    ->  \big\{ ... \big\}
--   \{    ->  \{ ... \}            (escaped braces, priority 2000)
--   ``    ->  ``...''              (LaTeX quotation marks)
--
-- Notes:
--   * Triggers are Lua patterns (regTrig = true). The character in front
--     of the trigger is captured and re-inserted, so nothing is deleted.
--   * wordTrig = false lets them fire directly after other text, e.g. x+l(
--   * The snippets are not restricted to math mode, so they also fire in
--     prose.
--   * tex.in_mathzone / tex.in_text are defined below but not used by any
--     snippet here. They call VimTeX (vimtex#syntax#in_mathzone), which
--     is not installed, so do not use them as conditions as they are.
-- ============================================================

local ls = require 'luasnip'
local s = ls.snippet
local i = ls.insert_node
local t = ls.text_node
local d = ls.dynamic_node
local f = ls.function_node
local fmta = require('luasnip.extras.fmt').fmta
local helpers = dofile(vim.fn.stdpath 'config' .. '/luasnippets/luasnip-helper-funcs.lua')
local get_visual = helpers.get_visual
-- Math context detection
local tex = {}
tex.in_mathzone = function()
  return vim.fn['vimtex#syntax#in_mathzone']() == 1
end
tex.in_text = function()
  return not tex.in_mathzone()
end

-- Return snippet tables
return {
  -- LEFT/RIGHT PARENTHESES
  s(
    { trig = '([^%a])l%(', regTrig = true, wordTrig = false, snippetType = 'autosnippet' },
    fmta('<>\\left(<>\\right)', {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  -- LEFT/RIGHT SQUARE BRACES
  s(
    { trig = '([^%a])l%[', regTrig = true, wordTrig = false, snippetType = 'autosnippet' },
    fmta('<>\\left[<>\\right]', {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  -- LEFT/RIGHT CURLY BRACES
  s(
    { trig = '([^%a])l%{', regTrig = true, wordTrig = false, snippetType = 'autosnippet' },
    fmta('<>\\left\\{<>\\right\\}', {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  -- BIG PARENTHESES
  s(
    { trig = '([^%a])b%(', regTrig = true, wordTrig = false, snippetType = 'autosnippet' },
    fmta('<>\\big(<>\\big)', {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  -- BIG SQUARE BRACES
  s(
    { trig = '([^%a])b%[', regTrig = true, wordTrig = false, snippetType = 'autosnippet' },
    fmta('<>\\big[<>\\big]', {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  -- BIG CURLY BRACES
  s(
    { trig = '([^%a])b%{', regTrig = true, wordTrig = false, snippetType = 'autosnippet' },
    fmta('<>\\big\\{<>\\big\\}', {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  -- ESCAPED CURLY BRACES
  s(
    { trig = '([^%a])\\%{', regTrig = true, wordTrig = false, snippetType = 'autosnippet', priority = 2000 },
    fmta('<>\\{<>\\}', {
      f(function(_, snip)
        return snip.captures[1]
      end),
      d(1, get_visual),
    })
  ),
  -- LATEX QUOTATION MARK
  s(
    { trig = '``', snippetType = 'autosnippet' },
    fmta("``<>''", {
      d(1, get_visual),
    })
  ),
}
