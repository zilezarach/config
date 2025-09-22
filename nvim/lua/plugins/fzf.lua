return {
  {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader><leader>", "<cmd>FzfLua files<cr>", desc = "Find Files" },
    },
    config = true, -- Use default config
  },
} 
