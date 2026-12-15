local M = {}

local function read_json(path)
  local file = io.open(path, 'r')
  if not file then
    return nil
  end

  local content = file:read('*a')
  file:close()

  local ok, decoded = pcall(vim.json.decode, content)
  return ok and type(decoded) == 'table' and decoded or nil
end

local function major_from_version(version)
  if type(version) ~= 'string' then
    return nil
  end
  return tonumber(version:match('(%d+)'))
end

local function major_from_spec(spec)
  if type(spec) ~= 'string' then
    return nil
  end

  spec = vim.trim(spec)
  -- Only trust simple specs like "6", "^6.0.0", "~7.1", "=7.0.2".
  -- Ranges such as ">=6 <7", "6 || 7", or tags are left undecided.
  if spec:find('%s') or spec:find('||') then
    return nil
  end

  local major = spec:match('^[~^=]?v?(%d+)')
  return major and tonumber(major) or nil
end

local function find_up(fname, root, relpath, handler)
  local dir = vim.fs.dirname(fname)
  if not dir or dir == '' then
    return nil
  end

  local root_norm = root and vim.fs.normalize(root) or nil
  local current = vim.fs.normalize(dir)

  while current and current ~= '' do
    local result = handler(vim.fs.joinpath(current, relpath))
    if result ~= nil then
      return result
    end

    if root_norm and current == root_norm then
      break
    end

    local parent = vim.fs.dirname(current)
    if not parent or parent == current then
      break
    end
    current = parent
  end

  return nil
end

--- Detect the TypeScript major version used by the project containing `bufnr`.
--- Prefers the installed package, then falls back to the package.json specifier.
---@param bufnr integer
---@param root string|nil
---@return integer|nil
function M.project_ts_major(bufnr, root)
  local fname = vim.api.nvim_buf_get_name(bufnr)
  if not fname or fname == '' then
    return nil
  end

  local installed = find_up(fname, root, 'node_modules/typescript/package.json', function(path)
    local pkg = read_json(path)
    return pkg and major_from_version(pkg.version) or nil
  end)
  if installed then
    return installed
  end

  return find_up(fname, root, 'package.json', function(path)
    local pkg = read_json(path)
    if not pkg then
      return nil
    end

    local spec = (pkg.devDependencies and pkg.devDependencies.typescript)
      or (pkg.dependencies and pkg.dependencies.typescript)
      or (pkg.peerDependencies and pkg.peerDependencies.typescript)
    return major_from_spec(spec)
  end)
end

--- Use the native TypeScript 7+ LSP only when the project uses TS 7+.
--- Projects on TS <= 6 (or undetected versions) fall back to vtsls.
---@param bufnr integer
---@param root string|nil
---@return boolean
function M.should_use_tsc(bufnr, root)
  local major = M.project_ts_major(bufnr, root)
  return major ~= nil and major >= 7
end

return M
