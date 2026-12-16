return {
  "L3MON4D3/LuaSnip",
  config = function(plugin, opts)
    -- include the default astronvim config that calls the setup call
    -- require("astronvim.plugins.configs.luasnip")(plugin, opts)

    local ls = require("luasnip")
    -- local fmt = require("luasnip.extras.fmt").fmt
    local rep = require("luasnip.extras").rep
    local s = ls.snippet
    local t = ls.text_node
    local i = ls.insert_node
    local c = ls.choice_node

    -- load snippets paths
    -- require("luasnip.loaders.from_vscode").lazy_load {
    --   paths = { vim.fn.stdpath "config" .. "/snippets" },
    -- }
    -- require("luasnip").filetype_extend("javascript", { "javascriptreact" })
    -- require("luasnip").filetype_extend("javascript", { "html" })

    -- c snippets will be present in c++ as well
    ls.filetype_extend("cpp", { "c" })

    ls.add_snippets("c", {
      s("for2", {
        t({ "for (int i = 0; i < x; i++) {", "\tfor (int j = 0; j < y; j++) {", "\t\t" }),
        i(1),
        t({ "", "\t}", "}" }),
      }),
    })

    ls.add_snippets("c", {
      s("sf", {
        t({ 'scanf("%' }),
        i(1),
        t({ '", &);' }),
      }),
    })

    ls.add_snippets("c", {
      s("pf", {
        t({ 'printf("' }),
        i(1),
        t({ '\\n");' }),
      }),
    })

    -- printf for decimal
    ls.add_snippets("c", {
      s("pfd", {
        t({ 'printf("%d\\n", ' }),
        i(1),
        t({ ");" }),
      }),
    })

    -- printf for decimal
    ls.add_snippets("c", {
      s("pfs", {
        t({ 'printf("%s\\n", ' }),
        i(1),
        t({ ");" }),
      }),
    })

    ls.add_snippets("c", {
      s("parray", {
        -- Calculate size
        t("int n_"),
        rep(1),
        t(" = sizeof("),
        i(1, "arr"),
        t(") / sizeof("),
        rep(1),
        t("[0]);"),
        t({ "", "" }),

        -- The for loop
        t("for (int i = 0; i < n_"),
        rep(1),
        t("; i++) {"),
        t({ "", "    " }),

        -- The printf statement with type choice
        t('printf("'),
        c(2, {
          t("%d"),
          t("%c"),
          t("%f"),
          t("%s"),
        }),
        t('\\n", '),
        rep(1),
        t("[i]);"),
        t({ "", "" }),

        -- Closing brace
        t("}"),
        i(0),
      }),
    })

    ls.add_snippets("javascript", {
      s("clg", {
        t({ "console.log(" }),
        i(1),
        t({ ");" }),
      }),
    })

    vim.keymap.set("n", "<leader><leader>s", "<cmd>Lazy reload LuaSnip<CR>")

    vim.keymap.set({ "i", "s" }, "<C-k>", function()
      if ls.expand_or_locally_jumpable() then
        ls.expand_or_jump()
      end
    end, { desc = "Expand or jump forward in LuaSnip", silent = true })
  end,
}
