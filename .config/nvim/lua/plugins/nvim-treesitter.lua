return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  dependencies = {
    { "windwp/nvim-ts-autotag" },
  },
  lazy = false,
  branch = "main",
  init = function()
    local ensureInstalled = {
      'lua',
      'typescript',
      'css',
      'dockerfile',
      'dot',
      'html',
      'javascript',
      'make',
      'markdown',
      'regex',
      'tsx',
      'yaml',
      'json',
      'gitignore',
      'bash',
      'go',
      'php',
      'php_only'
    }

    local alreadyInstalled = require('nvim-treesitter.config').get_installed()
    local parsersToInstall = vim.iter(ensureInstalled)
        :filter(function(parser)
          return not vim.tbl_contains(alreadyInstalled, parser)
        end)
        :totable()
    require('nvim-treesitter').install(parsersToInstall)

    local filetypes = vim.iter(ensureInstalled)
        :map(vim.treesitter.language.get_filetypes)
        :flatten()
        :totable()

    -- Treesitter indent misplaces unfinished code in these, and is slow in large JSON files
    local builtinIndentFiletypes = { 'sh', 'typescriptreact', 'javascriptreact', 'json', 'jsonc' }

    vim.api.nvim_create_autocmd('FileType', {
      pattern = filetypes,
      callback = function(args)
        -- Enable treesitter highlighting and disable regex syntax
        local parserAvailable = pcall(vim.treesitter.start)
        if parserAvailable and not vim.list_contains(builtinIndentFiletypes, args.match) then
          -- Enable treesitter-based indentation
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
  config = function()
    require('nvim-ts-autotag').setup({
      opts = {
        enable_close = true,
        enable_rename = true,
        enable_close_on_slash = false
      },
    })
  end
}
