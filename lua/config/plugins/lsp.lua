return {
  {
    "mason-org/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },

  -- kept it cuz might use it if i break the code..

  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "gopls",
          "pyright",
          "ts_ls",
          "cssls",
          "html",
          "tailwindcss",
          "bashls"


        },
      })
    end,
  },


  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "j-hui/fidget.nvim",

      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      require("fidget").setup({})


      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(ev)
          local opts = { buffer = ev.buf, silent = true }
        end
      })


      local capabilities = require('cmp_nvim_lsp').default_capabilities()
      local lspconfig = require("lspconfig")
      vim.lsp.config("lua_ls", {
        capabilities = capabilities,

        settings = {
          Lua = {
            runtime = {
              version = 'LuaJIT',
            },
            diagnostics = {
              globals = { "vim" },

            },
          },
        },
      })
      --
      -- vim.lsp.config("*",{
      --     capabilities=capabilities})

      vim.lsp.config("gopls", {
        capabilities = capabilities })
      vim.lsp.config("ts_ls", {
        capabilities = capabilities })
      vim.lsp.config("bashls", {
        capabilities = capabilities
      })
      vim.lsp.config("zls", {
        capabilities = capabilities })

      vim.lsp.config("rust-analyzer", {
        capabilities = capabilities })

      vim.lsp.config("pyright", { capabilities = capabilities })
      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
      vim.lsp.enable("lua_ls")
      vim.lsp.enable("pyright")
      vim.lsp.enable("rust-analyzer")


      vim.lsp.enable("zls")
      vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(
        vim.lsp.handlers.hover,
        {
          border = "rounded",
        }
      )

      vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(
        vim.lsp.handlers.signature_help,
        {
          border = "rounded",
        }
      )

      --    vim.keymap.set("n", "[d",vim.diagnostic.goto_next,{})
      --    vim.keymap.set("n", "]d", vim.diagnostic.goto_prev,{})
      -- vim.keymap.set("n", "ca", vim.lsp.buf.code_action,{})


      vim.diagnostic.config({
        virtual_text = true,
        -- update_in_insert = true,
        float = {
          focusable = false,
          style = "minimal",
          border = "rounded",
          source = true,
          header = "",
          prefix = "",
        },
      })
    end,
  },
  {
    "folke/lazydev.nvim",
    opts = {}
  }

}
