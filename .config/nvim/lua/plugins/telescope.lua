return {
    'nvim-telescope/telescope.nvim',
    branch = 'master',
    dependencies = {
        "nvim-lua/plenary.nvim",
        "folke/todo-comments.nvim"
    },
    config = function()
        local builtin = require("telescope.builtin")
        vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
        vim.keymap.set('n', '<C-p>', builtin.git_files, {})
        vim.keymap.set('n', "<leader>ft", "<Cmd>TodoTelescope<cr>",
            { desc = "Findtodos"})
    end
}
