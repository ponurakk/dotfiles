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
        "sql",
      })

      vim.filetype.add({
        extension = {
          ejs = "html",
          tsx = "typescriptreact",
          jsx = "javascriptreact",
        },
      })

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local buf = args.buf
          local ft = vim.bo[buf].filetype

          local lang = vim.treesitter.language.get_lang(ft)

          if not lang then
            return
          end

          local ok = pcall(vim.treesitter.start, buf, lang)

          if ok then
            vim.bo[buf].indentexpr =
            "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
