return {
    {
        "seblyng/roslyn.nvim",
        ft = "cs",
        init = function()
            vim.lsp.config("roslyn", {
                settings = {
                    ["csharp|background_analysis"] = {
                        dotnet_analyzer_diagnostics_scope = "none",
                        dotnet_compiler_diagnostics_scope = "openFiles",
                    },
                    ["csharp|code_lens"] = {
                        dotnet_enable_references_code_lens = false,
                    },
                },
            })
        end,
        opts = {
            filewatching = "none",
        },
    },
}
