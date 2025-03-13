return {
    'neovim/nvim-lspconfig',
    config = function(_, opts)
        require('lspconfig').clangd.setup{
            cmd = {
                'clangd-15',
                '--background-index',
                '--header-insertion=never',
                '--completion-style=detailed',
            },
            filetypes = { "c", "cpp" },
            root_dir = function(path_)
                vim.fs.dirname(
                    vim.fs.find(
                        {
                            'compile_commands.json',
                        },
                        {
                            upwards = true,
                            path = path_,
                        }
                    )[1]
                )
            end,
        }
        require('lspconfig').neocmake.setup{
            cmd = { "neocmakelsp", "--stdio" },
            filetypes = { "cmake" },
            root_dir = function(fname)
                return require('lspconfig').util.find_git_ancestor(fname)
            end,
            single_file_support = true,
            init_options = {
                format = {
                    enable = false
                },
                lint = {
                    enable = true
                },
                scan_cmake_in_package = true
            }
        }
        vim.diagnostic.config{
            underline = false,
            virtual_text = false,
            severity_sort = true,
        }
    end,
}
