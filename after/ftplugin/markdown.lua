vim.bo.formatoptions = 'a,t,p,n,w' -- 1
vim.bo.textwidth = 80
vim.bo.smartindent = false -- C-style: indents after prose lines starting "for", "if"...
vim.opt_local.colorcolumn = ""
vim.opt.spelllang = 'en_us'
vim.opt_local.spell = true

-- Auto-wrap prose only: tables, code blocks and frontmatter are left alone.
-- formatexpr returning 0 = handled (skip), 1 = use Vim's own wrapping.
local skip = { pipe_table = true, fenced_code_block = true, minus_metadata = true }
function _G.md_formatexpr()
  if vim.fn.getline(vim.v.lnum):match('^%s*|') then return 0 end
  local ok, node = pcall(function()
    -- vim.treesitter.get_parser():parse() -- testing: may stall render-markdown
    return vim.treesitter.get_node({ pos = { vim.v.lnum - 1, 0 } })
  end)
  while ok and node do
    if skip[node:type()] then return 0 end
    node = node:parent()
  end
  return 1
end
vim.bo.formatexpr = 'v:lua.md_formatexpr()'
