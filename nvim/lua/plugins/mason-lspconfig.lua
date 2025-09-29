return {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    config = function()
        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls",
                "pyright",
                "bashls",
                "jsonls",
                "html",
                "cssls",
                "ts_ls",
                "clangd",   -- C/C++
                "asm_lsp",  -- Assembly
            },
        })
    end,
}
