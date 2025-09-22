-- ~/.config/nvim/lua/plugins/alpha.lua
return {
  "goolord/alpha-nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    -- Disable LazyVim default dashboard
    vim.g.dashboard_disable_at_vimenter = 1

    local alpha = require("alpha")
    local dashboard = require("alpha.themes.dashboard")

    -- Custom ASCII art header
    dashboard.section.header.val = {
      [[                       .,,uod8B8bou,,.]],
      [[              ..,uod8BBBBBBBBBBBBBBBBRPFT?l!i:.]],
      [[         ,=m8BBBBBBBBBBBBBBBRPFT?!||||||||||||||]],
      [[         !...:!TVBBBRPFT||||||||||!!^^""'   ||||]],
      [[         !.......:!?|||||!!^^""'            ||||]],
      [[         !.........||||                     ||||]],
      [[         !.........||||  ##                 ||||]],
      [[         !.........||||                     ||||]],
      [[         !.........||||                     ||||]],
      [[         !.........||||                     ||||]],
      [[         !.........||||                     ||||]],
      [[         !.........||||                     ||||]],
      [[         `.........||||                    ,||||]],
      [[          .;.......||||               _.-!!|||||]],
      [[   .,uodWBBBBb.....||||       _.-!!|||||||||!:' ]],
      [[!YBBBBBBBBBBBBBBb..!|||:..-!!|||||||!iof68BBBBBb....]],
      [[!..YBBBBBBBBBBBBBBb!!||||||||!iof68BBBBBBRPFT?!::   `.]],
      [[!....YBBBBBBBBBBBBBBbaaitf68BBBBBBRPFT?!:::::::::     `.]],
      [[!......YBBBBBBBBBBBBBBBBBBBRPFT?!::::::;:!^"`;:::       `.]],
      [[!........YBBBBBBBBBBRPFT?!::::::::::^''...::::::;         iBBbo.]],
      [[`..........YBRPFT?!::::::::::::::::::::::::;iof68bo.      WBBBBbo.]],
      [[  `..........:::::::::::::::::::::::;iof688888888888b.     `YBBBP^']],
      [[    `........::::::::::::::::;iof688888888888888888888b.     `]],
      [[      `......:::::::::;iof688888888888888888888888888888b.]],
      [[        `....:::;iof688888888888888888888888888888888899fT!]],
      [[          `..::!8888888888888888888888888888888899fT|!^"' ]],
      [[            `' !!988888888888888888888888899fT|!^"' ]],
      [[                `!!8888888888888888899fT|!^"' ]],
      [[                  `!988888888899fT|!^"' ]],
      [[                    `!9899fT|!^"' ]],
      [[                      `!^"' ]],
    }

    -- Buttons
    dashboard.section.buttons.val = {
      dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
      dashboard.button("f", "󰍉  Find file", ":Telescope find_files<CR>"),
      dashboard.button("r", "  Recent", ":Telescope oldfiles<CR>"),
      dashboard.button("c", "  Config", ":e $MYVIMRC<CR>"),
      dashboard.button("q", "󰗼  Quit", ":qa<CR>"),
    }

    -- Footer
    dashboard.section.footer.val = "Welcome back, Zile 🚀"

    -- Apply alpha
    alpha.setup(dashboard.opts)

    -- Force alpha to open on VimEnter (empty buffers or directories)
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function()
        require("alpha").start(true)
      end
    })
  end,
}

