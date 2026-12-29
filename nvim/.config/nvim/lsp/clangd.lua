return {
    cmd = {
        'clangd',
        '--background-index',
        '--header-insertion=never',
        '--completion-style=detailed',
    },
    filetypes = { 'c', 'cpp' },
    root_markers = { 'compile_commands.json' }
}
