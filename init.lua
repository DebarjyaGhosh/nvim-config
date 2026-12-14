-- Leader key & core editor options
vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.clipboard = "unnamedplus" -- Sync with Windows clipboard
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Bootstrap lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- 1. VS Code Dark+ Theme
  {
    "Mofiqul/vscode.nvim",
    priority = 1000,
    config = function()
      require("vscode").setup({ transparent = false })
      vim.cmd.colorscheme("vscode")
    end,
  },

  -- 2. Left File Explorer Sidebar (VS Code Explorer)
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle File Explorer" },
    },
    opts = {
      window = { width = 30 },
      filesystem = {
        filtered_items = { hide_dotfiles = false },
      },
    },
  },

  -- 3. Top File Tabs (VS Code Editor Tabs)
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = function()
      require("bufferline").setup({
        options = {
          diagnostics = false,
          offsets = {
            { filetype = "neo-tree", text = "EXPLORER", text_align = "left", separator = true },
          },
        },
      })
    end,
  },

  -- 4. Bottom Status Bar (VS Code Status Bar)
  {
    "nvim-lualine/lualine.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    config = function()
      require("lualine").setup({
        options = { theme = "vscode" },
      })
    end,
  },

  -- 5. Fuzzy Finder (VS Code Ctrl+P & Ctrl+Shift+F)
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Search Text in Project" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Switch Open Buffers" },
    },
  },

  -- 6. AST Syntax Highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "cpp", "c", "python", "lua", "sql", "markdown", "json" },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },

  -- 7. Git Gutter Diff Indicators
  {
    "lewis6991/gitsigns.nvim",
    config = function()
      require("gitsigns").setup()
    end,
  },

  -- 8. Integrated Terminal (VS Code Ctrl+`)
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    config = function()
      require("toggleterm").setup({
        open_mapping = [[<c-\>]],
        direction = "horizontal",
        size = 12,
      })
    end,
  },
})

-- Clean Keymaps for Tabs & Window Navigation
vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Tab" })
vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Previous Tab" })
vim.keymap.set("n", "<leader>x", "<cmd>bdelete<cr>", { desc = "Close Tab" })
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to Left Split" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to Right Split" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to Lower Split" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to Upper Split" })
