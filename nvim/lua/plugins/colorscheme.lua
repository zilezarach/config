return {
  {
    "thesimonho/kanagawa-paper.nvim",
    lazy = false, -- Load immediately
    priority = 1000, -- Ensure it loads before other plugins
    config = function()
      require("kanagawa-paper").setup({
        undercurl = true,
        transparent = false,
        gutter = false,
        diag_background = true,
        dim_inactive = false,
        terminal_colors = true,
        cache = true, -- Enable cache for faster startup
        styles = {
          comment = { italic = true },
          functions = { italic = false },
          keyword = { italic = false, bold = false },
          statement = { italic = false, bold = false },
          type = { italic = false },
        },
        -- You can customize colors here if needed
        colors = {
          palette = {},
          theme = {
            ink = {},
            canvas = {},
          },
        },
        overrides = function(colors)
          return {}
        end,
      })
      -- Set the theme - options: "kanagawa-paper", "kanagawa-paper-ink", "kanagawa-paper-canvas"
      vim.cmd.colorscheme("kanagawa-paper-ink") -- Dark theme for night coding
    end,
  },
}
