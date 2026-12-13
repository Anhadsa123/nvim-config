local function setup_typst_conceal()
  vim.opt_local.conceallevel = 2
  vim.opt_local.concealcursor = "nc"

  vim.keymap.set("n", "<leader>tc", function()
    vim.opt_local.conceallevel = vim.wo.conceallevel == 0 and 2 or 0
  end, { buffer = true, desc = "Toggle math conceal" })
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "typst",
  callback = setup_typst_conceal,
})

return {
  {
    "chomosuke/typst-preview.nvim",
    ft = "typst",
    version = "1.*",
    opts = {},
    keys = {
      { "<leader>tp", "<cmd>TypstPreview<cr>", desc = "Typst preview" },
      { "<leader>ts", "<cmd>TypstPreviewStop<cr>", desc = "Stop Typst preview" },
    },
  },

  {
    "pxwg/math-conceal.nvim",
    cond = false, 
    ft = "typst",
    config = function()
      require("math-conceal").setup({})
    end,
  },
}
