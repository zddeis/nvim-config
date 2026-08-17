local projects_dir = vim.fn.expand('~/projects')

local function get_projects()
	local items = {}
	local ok, dirs = pcall(vim.fn.readdir, projects_dir)
	if not ok then
		return items
	end
	for _, d in ipairs(dirs) do
		local path = projects_dir .. '/' .. d
		if vim.fn.isdirectory(path) == 1 then
			table.insert(items, d)
		end
	end
	table.sort(items)
	return items
end

local M = {}

function M.select()
	local projects = get_projects()
	if #projects == 0 then
		vim.notify('No projects found under ~/projects/', vim.log.levels.WARN)
		return
	end
	vim.ui.select(projects, {
		prompt = 'Select project:',
	}, function(choice)
		if choice then
			local path = projects_dir .. '/' .. choice
			vim.fn.chdir(path)
			vim.cmd.Ex()
			vim.notify('Switched to project: ' .. choice, vim.log.levels.INFO)
		end
	end)
end

return M
