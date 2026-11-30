return {
  {
    "j-hui/fidget.nvim",
    opts = {},
  },
  {
    "williamboman/mason.nvim",
    opts = {},
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = true },
    },
    config = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)
          if client and client.server_capabilities.inlayHintProvider then
            vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
          end
          -- whatever other lsp config you want
        end,
      })

      -- ##### SETUP #####
      -- Lua
      vim.lsp.enable("lua_ls")

      -- JavaScript/TypeScript
      local vue_language_server_path = vim.fn.stdpath('data') ..
          "/mason/packages/vue-language-server/node_modules/@vue/language-server"
      vim.lsp.config('vtsls', {
        settings = {
          vtsls = {
            tsserver = {
              globalPlugins = {
                {
                  name = '@vue/typescript-plugin',
                  location = vue_language_server_path,
                  languages = { 'vue' },
                  configNamespace = 'typescript',
                },
              },
            },
          },
        },
        filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact', 'vue' },
      })
      vim.lsp.enable("vue_ls")
      vim.lsp.enable("vtsls")
      vim.lsp.enable("biome")

      -- tailwindcss
      vim.lsp.enable("tailwindcss")

      -- svelte
      vim.lsp.enable("svelte")

      -- html
      vim.lsp.enable("html")
      vim.lsp.enable("cssls")

      -- markdown
      vim.lsp.enable("mdx_analyzer")

      -- htmx
      -- vim.lsp.enable("htmx")
      -- vim.lsp.config("htmx", { filetypes = { "templ" } })

      -- templ
      vim.lsp.enable("templ")

      -- EMMET
      vim.lsp.config("emmet_language_server", {
        filetypes = {
          "astro",
          "css",
          "eruby",
          "html",
          "htmlangular",
          "htmldjango",
          "javascriptreact",
          "less",
          "pug",
          "sass",
          "scss",
          "templ",
          "typescriptreact",
          "vue",
        },
      })
      vim.lsp.enable("emmet_language_server")

      -- GO
      vim.lsp.enable("gopls")
      vim.lsp.enable("golangci_lint_ls")

      -- HASKELL
      -- Own Plugin

      -- Rust
      -- Own Plugin

      -- C/C++
      vim.lsp.enable("clangd")
      vim.lsp.enable("neocmake")

      -- Texting

      vim.lsp.enable("tinymist")
      vim.lsp.enable("ltex_plus")
      vim.lsp.config("ltex_plus", { filetypes = { "tex", "latex", "bib" } })
      vim.lsp.enable("texlab")
      vim.lsp.enable("vale_ls")
      vim.lsp.enable("harper_ls")
      vim.lsp.config("harper_ls", { filetypes = { "md", "mdx", "tex", "typst" } })
      vim.lsp.enable("typos_lsp")

      -- SQL
      vim.lsp.enable("sqls")

      -- PYTHON
      vim.lsp.enable("ruff")
      -- vim.lsp.enable("pyright")
      --vim.lsp.enable("pyrefly")
      vim.lsp.enable("ty")

      -- Docker
      vim.lsp.enable("dockerls")
      vim.lsp.enable("docker_compose_language_service")

      --- CONFIGURATION LANGS
      --vim.lsp.enable("yamlls")
      vim.lsp.config["yamlschemarouter"] = {
        cmd = { "yaml-schema-router" },
        filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yaml.helm-values" },
        settings = {},
      }
      vim.lsp.enable("yamlschemarouter")
      vim.lsp.enable("jsonls")
      vim.lsp.enable("jsonnet_ls")
      vim.lsp.enable("ansiblels")
      vim.lsp.enable("helm_ls")
      vim.lsp.enable("hyprls")
      vim.lsp.enable("terraformls")

      -- Gitlab Ci
      vim.lsp.enable("gitlab_ci_ls")

      -- BASH/ZSH/SH?
      vim.lsp.enable("bashls")

      -- starlark
      vim.lsp.enable("starpls")
      vim.lsp.enable("bzl")

      -- Java
      vim.lsp.enable("jdtls")

      -- Kotlin
      vim.lsp.enable("kotlin_lsp")
      vim.lsp.enable("gradle-language-server")
    end,
  },
}
