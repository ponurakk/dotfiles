local M = {
  ensure_installed = {
    { "rust-analyzer", condition = function() return vim.fn.executable("rustup") == 1 end },
    { "clangd",        condition = function() return vim.fn.executable("clang") == 1 end },
    { "gopls",         condition = function() return vim.fn.executable("go") == 1 end },
    "typescript-language-server",
    "html-lsp",
    "lua-language-server",
    "bash-language-server",
    "css-lsp",
    "json-lsp",
    "marksman",
    "tailwindcss-language-server",
    "taplo",
    "djlint",
    "qmlls",
  },
}

function M.on_attach(client, bufnr)
  if client.server_capabilities.documentSymbolProvider then
    require("nvim-navic").attach(client, bufnr)
  end
end

function M.capabilities()
  return require("cmp_nvim_lsp").default_capabilities()
end

function M.rust_setup()
  vim.lsp.config("rust_analyzer", {
    settings = {
      ["rust-analyzer"] = {
        cargo = {
          allFeatures = true,
        },
        procMacro = {
          enable = true,
        },
        check = {
          command = "clippy",
          extraArgs = {
            "--",
            "-D", "clippy::unwrap_used",
            "-W", "missing_docs",
            "-W", "clippy::pedantic",
          },
        },
        inlayHints = {
          lifetimeElisionHints = {
            enable = true,
            useParameterNames = true,
          },
        },
      },
    },
  })
end

function M.lua_setup()
  local function get_lazy_plugin_lua_dirs()
    local lazy_path = vim.fn.stdpath("data") .. "/lazy"
    local dirs = {}
    local handle = vim.uv.fs_scandir(lazy_path)

    if handle then
      while true do
        local name, type = vim.uv.fs_scandir_next(handle)
        if not name then
          break
        end

        if type == "directory" then
          local plugin_lua_path = lazy_path .. "/" .. name .. "/lua"

          if vim.fn.isdirectory(plugin_lua_path) == 1 then
            table.insert(dirs, plugin_lua_path)
          end
        end
      end
    end

    return dirs
  end

  vim.lsp.config("lua_ls", {
    settings = {
      Lua = {
        workspace = {
          checkThirdParty = false,
          library = vim.list_extend({
            vim.env.VIMRUNTIME,
            vim.fn.stdpath("config"),
            "/usr/share/lua/5.1/",
          }, get_lazy_plugin_lua_dirs()),
        },
        telemetry = {
          enable = false,
        },
      },
    },
  })
end

function M.html_setup()
  vim.lsp.config("html", {
    filetypes = {
      "html",
      "templ",
      "twig",
      "hbs",
      "htmldjango",
    },
  })
end

function M.ts_setup()
  vim.lsp.config("ts_ls", {
    init_options = {
      plugins = {
        {
          name = "@vue/typescript-plugin",
          location = vim.fn.expand(
            "$HOME/.local/share/pnpm/global/5/node_modules/@vue/typescript-plugin"
          ),
          languages = {
            "typescript",
            "vue",
          },
        },
      },
    },
    filetypes = {
      "javascript",
      "typescript",
      "typescript.tsx",
      "typescriptreact",
      "vue",
    },
  })
end

function M.json_setup()
  vim.lsp.config("jsonls", {
    settings = {
      json = {
        schemas = require("schemastore").json.schemas(),
        validate = {
          enable = true,
        },
      },
    },
  })
end

function M.qmlls_setup()
  vim.lsp.config("qmlls", {
    cmd = {
      "/usr/lib/qt6/bin/qmlls",
    },
    root_dir = function(bufnr, on_dir)
      local root = vim.fs.root(bufnr, {
        "Cargo.toml",
        ".git",
      })

      if root then
        on_dir(root)
      end
    end,
  })
end

function M.elixir_setup()
  vim.lsp.config("expert", {
    cmd = {
      "expert",
      "--stdio",
    },
  })
end

function M.setup()
  local registry = require("mason-registry")

  -- Install requested Mason packages.
  for _, pkg_spec in ipairs(M.ensure_installed) do
    local name
    local condition = true

    if type(pkg_spec) == "table" then
      name = pkg_spec[1]
      condition = not pkg_spec.condition or pkg_spec.condition()
    else
      name = pkg_spec
    end

    if condition then
      local ok, pkg = pcall(registry.get_package, name)

      if ok and not pkg:is_installed() then
        pkg:install()
      end
    end
  end

  -- Shared native LSP configuration.
  vim.lsp.config("*", {
    on_attach = M.on_attach,
    capabilities = M.capabilities(),
  })

  -- Configure servers before enabling them.
  M.rust_setup()
  M.ts_setup()
  M.html_setup()
  M.lua_setup()
  M.json_setup()
  M.qmlls_setup()
  M.elixir_setup()

  -- Enable installed LSP servers.
  local package_to_lspconfig = {}

  for _, pkg_spec in ipairs(registry.get_all_package_specs()) do
    local lsp_name = vim.tbl_get(pkg_spec, "neovim", "lspconfig")

    if lsp_name then
      package_to_lspconfig[pkg_spec.name] = lsp_name
    end
  end

  for _, pkg in ipairs(registry.get_installed_packages()) do
    if pkg.spec.categories[1] == "LSP" then
      local lsp_name = package_to_lspconfig[pkg.name]

      if lsp_name then
        vim.lsp.enable(lsp_name)
      end
    end
  end

  -- LSP keymaps.
  local group = vim.api.nvim_create_augroup("UserLspConfig", {
    clear = true,
  })

  vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function(event)
      vim.keymap.set("n", "K", vim.lsp.buf.hover, {
        buffer = event.buf,
      })

      vim.keymap.set({ "n", "v" }, "<C-CR>", vim.lsp.buf.code_action, {
        buffer = event.buf,
      })
    end,
  })
end

return M
