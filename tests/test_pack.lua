-- tests/test_pack.lua — Standalone verification + sibling-scan fixture test
-- Run: luajit tests/test_pack.lua

package.path = "./?.lua;./?/init.lua;" .. package.path

local pass, fail = 0, 0
local function check(name, cond, detail)
  if cond then
    pass = pass + 1
  else
    fail = fail + 1
    io.stderr:write("FAIL: " .. name .. (detail and (" — " .. tostring(detail)) or "") .. "\n")
  end
end

local function read_all(path)
  local f = io.open(path, "rb")
  if not f then return nil end
  local t = f:read("*a")
  f:close()
  return t
end

-- 1. Manifest checks
local manifest = read_all("pyro-plugin.moon")
check("pyro-plugin.moon exists", manifest ~= nil and #manifest > 0)
if manifest then
  check("manifest name is adventure-pack-kq4", manifest:match('name:%s*"adventure%-pack%-kq4"') ~= nil)
  check("manifest version is 0.1.0", manifest:match('version:%s*"0%.1%.0"') ~= nil)
  check("manifest min_pyro is 0.8.11", manifest:match('min_pyro:%s*"0%.8%.11"') ~= nil)
  check("manifest author is movablecode", manifest:match('author:%s*"movablecode"') ~= nil)
  check("manifest declares adventure >=0.2.0 dependency",
    manifest:match("dependencies:") ~= nil and manifest:match('adventure:%s*">=0%.2%.0"') ~= nil)
end

-- 2. pack.lua & init.lua shell
local pack = require("pack")
local from_init = require("init")
check("pack.lua returns table with id=kq4", type(pack) == "table" and pack.id == "kq4")
check("pack.lua uses sierra profile", pack.profile == "sierra")
check("init.lua returns pack table", from_init == pack)

-- 3. Sibling plugin directory discovery fixture
local tmp = "/tmp/adv_kq4_scan_fixture"
os.execute('rm -rf "' .. tmp .. '" && mkdir -p "' .. tmp .. '/installed/adventure-pack-kq4" "' .. tmp .. '/installed/unrelated"')
os.execute('cp pack.lua "' .. tmp .. '/installed/adventure-pack-kq4/pack.lua"')
os.execute('echo "-- not a pack" > "' .. tmp .. '/installed/unrelated/init.lua"')

local found = {}
local p = io.popen('ls -1 "' .. tmp .. '/installed" 2>/dev/null')
if p then
  for entry in p:lines() do
    local candidate = tmp .. "/installed/" .. entry .. "/pack.lua"
    local f = io.open(candidate, "rb")
    if f then
      f:close()
      found[#found + 1] = entry
    end
  end
  p:close()
end
os.execute('rm -rf "' .. tmp .. '"')
check("sibling scan fixture detects only adventure-pack-kq4", #found == 1 and found[1] == "adventure-pack-kq4",
  table.concat(found, ","))

-- 4. Required pack subdirectories exist
for _, rel in ipairs({ "data/rooms.lua", "data/exits.lua", "data/hotspots.lua", "data/scenes.lua", "text/ko/lines.lua" }) do
  check("required file exists: " .. rel, read_all(rel) ~= nil)
end

print(string.format("PACK kq4 tests: %d passed, %d failed", pass, fail))
os.exit(fail == 0 and 0 or 1)
