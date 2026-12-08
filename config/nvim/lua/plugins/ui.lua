return {
  -- The colorscheme is local: colors/cockpit.lua (loaded in init.lua).

  -- One icon color for every filetype, so icons stay in the red palette.
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true,
    config = function()
      local devicons = require("nvim-web-devicons")
      devicons.setup({ color_icons = false })
      devicons.set_default_icon("", require("cockpit.palette").dim, 167)
    end,
  },

  {
    "romgrk/barbar.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    init = function() vim.g.barbar_auto_setup = false end,
    opts = {},
  },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "cockpit",
        globalstatus = true,
        component_separators = "",
        -- Shade-block fades into the panel (see lua/cockpit/palette.lua);
        -- the mode and location blocks use short ones, as in tmux.
        section_separators = {
          left = require("cockpit.palette").glyphs.long.fade,
          right = require("cockpit.palette").glyphs.long.rise,
        },
      },
      sections = {
        lualine_a = {
          {
            "mode",
            fmt = function(s) return s:sub(1, 1) end,
            separator = { right = require("cockpit.palette").glyphs.short.fade },
          },
        },
        lualine_b = { "branch", "diff" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = {
          -- Word count in prose buffers
          {
            function()
              local wc = vim.fn.wordcount()
              return (wc.visual_words or wc.words) .. " words"
            end,
            cond = function()
              return vim.tbl_contains({ "typst", "markdown", "tex", "text" }, vim.bo.filetype)
            end,
          },
          "diagnostics",
        },
        lualine_y = { "filetype" },
        lualine_z = { { "location", separator = { left = require("cockpit.palette").glyphs.short.rise } } },
      },
      extensions = { "neo-tree", "lazy" },
    },
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {},
  },
}
