return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  build = ':TSUpdate',
  lazy = false,
  config = function()
    local treesitter = require 'nvim-treesitter'
    treesitter.install { 'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'vim', 'vimdoc' }

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
        if not lang then
          return
        end

        local function start()
          if vim.api.nvim_buf_is_loaded(args.buf) then
            vim.treesitter.start(args.buf, lang)
            if lang ~= 'ruby' then
              vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
          end
        end

        if vim.api.nvim_get_runtime_file('parser/' .. lang .. '.so', false)[1] then
          start()
        elseif require('nvim-treesitter.parsers')[lang] then
          treesitter.install(lang):await(function(err, success)
            if err then
              vim.notify(err, vim.log.levels.ERROR)
            elseif success then
              start()
            end
          end)
        end
      end,
    })
  end,
}
