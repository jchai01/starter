return {
  {
    "CRAG666/code_runner.nvim",
    config = true,
    dependencies = {
      "preservim/vimux", -- enable output to go to tmux pane
    },
    opts = {
      mode = "vimux",
      project = {
        -- project specific setup example
        -- ["~/repos/intro.js-react/"] = {
        --   name = "introjs", -- name is required
        --   command = "npm test",
        -- },

        -- ["~/Desktop/c/"] = {
        --   name = "leetcode",
        --   command = "cd $dir && gcc -g -Wall -lm -fsanitize=address $fileName && ./a.out",
        -- },
        -- me/jchai/Desktop/c && make
        --
      },
      filetype = {
        -- java = {
        --   "cd $dir &&",
        --   "javac $fileName &&",
        --   me/jchai/Desktop/c && make
        --
        --   "java $fileNameWithoutExt",
        -- },
        -- python = "python3 -u",
        -- typescript = "deno run",
        -- javascript = "npm test",
        -- js = "npm test",
        -- rust = {
        --   "cd $dir &&",
        --   "rustc $fileName &&",
        --   "$dir/$fileNameWithoutExt",
        -- },
        -- c = "cd $dir && gcc $fileName -o /tmp/$fileNameWithoutExt && /tmp/$fileNameWithoutExt",

        -- ensure no Makefile in the directory, or it would default to running that
        c = "cd $dir && cc -g -Wall -lm -fsanitize=address,undefined $fileName && ./a.out < in.txt",
        cpp = "cd $dir && g++ -g -Wall -lm -fsanitize=address,undefined $fileName && ./a.out",
      },
    },
    keys = {
      {
        "<leader>r",
        mode = { "n" },
        function()
          require("code_runner").run_code()
        end,
        desc = "run code runner",
      },
    },
  },
}
