return {
  "andrewferrier/debugprint.nvim",
  opts = {
    filetypes = {

      -- customizing c so line does not get split into 2 by lsp, enabling the ":Debugprint delete" to work
      ["c"] = {
        left = 'printf("',
        -- left = 'fprintf(stderr, "',

        right = '\\n", );',
        -- right = '\\n", __FILE__, __LINE__);',

        mid_var = '%d\\n", ',
        -- mid_var = '%d\\n", __FILE__, __LINE__, ',

        -- right_var = ");",

        location = "",
        -- location = "%s:%d",
      },
    },
  },
  dependencies = {
    -- "nvim-mini/mini.nvim", -- Optional: Needed for line highlighting (full mini.nvim plugin)
  },

  lazy = false,

  -- Remove the following line to use development versions,
  -- not just the formal releases
  -- version = "*",
}
