return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      require("nvim-treesitter").install({
        "c",
        "cpp",
        "lua",
        "python",
        "rust",
        "javascript",
        "typescript",
        "bash",
        "kotlin",
        "sql",
      })

      local parsers = {
        c = true,
        cpp = true,
        lua = true,
        python = true,
        rust = true,
        javascript = true,
        typescript = true,
        bash = true,
        kotlin = true,
        sql = true,
      }

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local ft = vim.bo[args.buf].filetype

          if not parsers[ft] then
            return
          end

          vim.treesitter.start(args.buf, ft)

          vim.bo[args.buf].indentexpr =
          "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
