local ts = require('nvim-treesitter')

-- Parser list lives in lua/svens/ts_parsers.lua
ts.install(require('svens.ts_parsers'))

vim.api.nvim_create_autocmd('FileType', {
     callback = function()
         pcall(vim.treesitter.start)
     end,
})

