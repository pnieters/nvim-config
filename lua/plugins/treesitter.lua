return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local install_dir = vim.fn.stdpath("data") .. "/site"
        vim.opt.runtimepath:prepend(install_dir)

        local ts = require("nvim-treesitter")
        ts.setup({
            install_dir = install_dir,
        })

        ts.install({
            "bash", "c", "cpp", "html", "javascript", "json", "julia",
            "latex", "lua", "markdown", "markdown_inline", "python",
            "rust", "svelte", "typescript", "vim", "vimdoc",
        })

        vim.api.nvim_create_autocmd("FileType", {
            callback = function(ev)
                local max_filesize = 1024 * 1024 -- 1 MB
                local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(ev.buf))
                if ok and stats and stats.size > max_filesize then
                    return
                end
                pcall(vim.treesitter.start, ev.buf)
            end,
        })
    end,
}
