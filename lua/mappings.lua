require "nvchad.mappings"
local dap = require("dap")

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

map("n", "<C-h>", "<cmd> TmuxNavigateLeft <CR>", { desc = "window left" })
map("n", "<C-l>", "<cmd> TmuxNavigateRight <CR>", { desc = "window right" })
map("n", "<C-j>", "<cmd> TmuxNavigateDown <CR>", { desc = "window down" })
map("n", "<C-k>", "<cmd> TmuxNavigateUp <CR>", { desc = "window up" })

map("n", "<leader>gs", vim.cmd.Git)

-- telescope
local telescope = require("telescope")
local builtin = require('telescope.builtin')
local Hooks = require("git-worktree.hooks")

map('n', '<leader>pf', builtin.find_files, {})
map('n', '<C-p>', builtin.git_files, {})
map('n', '<leader>ps', function()
  builtin.grep_string({ search = vim.fn.input("Grep > ") });
end)

-- telescope: Quick access to switch worktrees
map("n", "<leader>gw", function()
  telescope.extensions.git_worktree.git_worktree()
end, { desc = "List Git Worktrees" })

-- telescope: Quick access to create a worktree
map("n", "<leader>gn", function()
  telescope.extensions.git_worktree.create_git_worktree()
end, { desc = "Create Git Worktree" })

-- undotree
map('n', '<leader>u', vim.cmd.UndotreeToggle)

map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

map("x", "<leader>p", [["_dP]])
map({ "n", "v" }, "<leader>d", [["_d]])

map({ "n", "v" }, "<leader>y", [["+y]])
map("n", "<leader>Y", [["+Y]])

--keep cursor on the middle when scroll half pag
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

-- keep vim search on the middle of the screen
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- dap
map("n", "<Leader>dt", dap.toggle_breakpoint, {})
map("n", "<Leader>dc", dap.continue, {})

-- show error messages
map('n', '<C-m>', vim.diagnostic.goto_next, {})

map("n", "[c", function()
  require("treesitter-context").go_to_context(vim.v.count1)
end, { silent = true })

-- refactoring
map("x", "<leader>re", ":Refactor extract ")
-- map("x", "<leader>rf", ":Refactor extract_to_file ")

-- map("x", "<leader>rv", ":Refactor extract_var ")

-- map({ "n", "x" }, "<leader>ri", ":Refactor inline_var")

-- map("n", "<leader>rI", ":Refactor inline_func")

-- map("n", "<leader>rb", ":Refactor extract_block")
-- map("n", "<leader>rbf", ":Refactor extract_block_to_file")
