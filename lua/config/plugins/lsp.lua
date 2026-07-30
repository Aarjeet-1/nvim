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
          vim.keymap.set("n", "K", vim.lsp.buf.hover, {})

          vim.keymap.set("i", "<C-k>", function() vim.lsp.buf.signature_help() end, { desc = "Signature Help" })


          vim.keymap.set("n", "gO", vim.lsp.buf.declaration, { desc = "Go to declaration" })
          --
          -- vim.keymap.set("n", "gd", "<cmd>Telescope lsp_definitions<CR>", { desc = "Show LSP definitions"
          -- })


          opts.desc = "Show buffer diagnostics"
          -- vim.keymap.set("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", opts)
          vim.keymap.set("n", "<leader>D", function() require("snacks").picker.diagnostics_buffer() end, opts)


          -- opts.desc = "Show line diagnostics"
          -- vim.keymap.set("n", "df", function() vim.diagnostic.open_float() end, opts)


          vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})

          vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})

          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})

          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "[R]e[n]ame Symbol" })

          vim.keymap.set("i", "<F2>", vim.lsp.buf.rename, { desc = "Rename Symbol" })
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
            completion = {
              callSnippet = "Replace",
            },
            diagnostics = {
              globals = { "vim" },

            },
            workspace = {
              library = {
                [vim.fn.expand("$VIMRUNTIME/lua")] = true,
                [vim.fn.stdpath("config") .. "/lua"] = true,
              },
            }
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
      local servers = {

        "lua_ls",
        "gopls",
        "pyright",
        "ts_ls",
        "cssls",
        "html",
        "tailwindcss",
        "bashls",
        "zls",
        "rust_analyzer",
      }
      vim.lsp.enable({
        "lua_ls",
        "gopls",
        "pyright",
        "rust_analyzer",
        "ts_ls"
      })


      for _, server in ipairs(servers) do
        vim.lsp.enable(server)
      end
      -- vim.lsp.enable("lua_ls")
      -- vim.lsp.enable("pyright")
      -- vim.lsp.enable("rust-analyzer")


      --     vim.lsp.enable("zls")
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
