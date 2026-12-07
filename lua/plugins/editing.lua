return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true,
      fast_wrap = {},
      disable_filetype = { "TelescopePrompt", "vim" },
    },
  },

  {
    "diogo464/hotreload.nvim",
    event = "VeryLazy",
    opts = {
      silent = true,
    },
  },
}
