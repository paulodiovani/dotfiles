-- luacheck: globals vim
-- Add an `(a)llow` choice to the exrc prompt, so trusting does not require `(v)iew` + `:trust`.
local secure = vim.secure
local secure_read = secure.read

secure.read = function(path)
  local confirm = vim.fn.confirm
  local allowed = false
  vim.fn.confirm = function(msg, choices, default)
    if choices:find('&allow') then
      return confirm(msg, choices, default)
    end
    local choice = confirm(msg, choices:gsub('\n&deny', '\n&allow\n&deny'), default)
    allowed = choice == 3
    return ({ [0] = 0, 1, 2, 4, 3 })[choice]
  end
  local ok, contents = pcall(secure_read, path)
  vim.fn.confirm = confirm
  assert(ok, contents)
  if allowed then
    secure.trust({ action = 'allow', path = path })
  end
  return contents
end
