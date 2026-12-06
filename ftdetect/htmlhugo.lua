local function is_hugo_project(root)
    local markers = {
        "hugo.toml",
        "hugo.yaml",
        "hugo.yml",
        "config/_default/hugo.toml",
        "config/_default/hugo.yaml",
        "config/_default/hugo.yml",
    }

    for _, marker in ipairs(markers) do
        if vim.uv.fs_stat(root .. "/" .. marker) then
            return true
        end
    end

    -- Some Hugo projects don't keep their configuration in the
    -- project itself. A layouts directory is a strong Hugo signal.
    return vim.uv.fs_stat(root .. "/layouts") ~= nil
end

local function find_hugo_root(path)
    local dir = vim.fs.dirname(vim.fs.normalize(path))

    while dir do
        if is_hugo_project(dir) then
            return dir
        end

        local parent = vim.fs.dirname(dir)

        if parent == dir then
            break
        end

        dir = parent
    end

    return nil
end

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    group = vim.api.nvim_create_augroup("hugo_filetype", {
        clear = true,
    }),

    pattern = "*.html",

    callback = function(event)
        if find_hugo_root(event.file) then
            vim.bo[event.buf].filetype = "htmlhugo"
        end
    end,
})
