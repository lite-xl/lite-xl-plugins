-- mod-version:3
-- Select groups like 2x90@150 4x90@600 (jobs x seconds per attempt @ seconds until due).
-- Reference for the single-attempt calculation
-- https://github.com/primitivesystemsdev/examples/blob/831e186d7794eb85492916e523040f644c25b8f8/examples/worker-deadlines.mjs
local core = require "core"
local command = require "core.command"

local function estimate(groups, tries)
  local slots, slack = 1, math.huge
  for _, g in ipairs(groups) do
    local deadline = g.deadline
    -- The next attempt of a job cannot start until the last one ends.
    if g.seconds * tries > deadline then
      return string.format("%ds for one job, beyond its %ds deadline", g.seconds * tries, deadline)
    end

    local work, attempts = 0, 0
    for _, other in ipairs(groups) do
      if other.deadline <= deadline then
        work = work + other.count * tries * other.seconds
        attempts = attempts + other.count * tries
        -- Durations are descending. Every attempt counted so far is at
        -- least this long, and one attempt cannot be split between slots.
        local capacity = math.floor(deadline / other.seconds)
        if capacity > 0 then
          slots = math.max(slots, math.ceil(attempts / capacity))
        end
      end
    end
    slots = math.max(slots, math.ceil(work / deadline))
    slack = math.min(slack, deadline - work)
  end
  if slots == 1 then
    return string.format("1 slot with %ds minimum slack", slack)
  end
  return string.format("at least %d slots", slots)
end

command.add("core.docview!", {
  ["worker-deadlines:check-selection"] = function(view)
    local groups = {}
    local text = view.doc:get_selection_text()
    if #text > 4096 then
      return core.error("Select up to 64 groups in 4096 bytes")
    end
    if not text:find("%S") then
      return core.log("Select jobs x seconds each @ deadline in seconds, e.g. 2x90@150 4x90@600")
    end
    for token in text:gmatch("%S+") do
      if #groups == 64 then
        return core.error("Select at most 64 groups")
      end
      local count, seconds, deadline = token:match("^([1-9]%d*)x([1-9]%d*)@([1-9]%d*)$")
      if not count or #count > 6 or #seconds > 6 or #deadline > 6 then
        return core.error("Group %d needs positive integers up to 999999, e.g. 2x90@150", #groups + 1)
      end
      table.insert(groups, {
        count = tonumber(count), seconds = tonumber(seconds), deadline = tonumber(deadline)
      })
    end
    table.sort(groups, function(a, b) return a.seconds > b.seconds end)
    -- All jobs ready now. Excludes queue delay, startup and retry backoff.
    core.log("Ready now, work only. First try needs %s. One full retry each needs %s.",
      estimate(groups, 1), estimate(groups, 2))
  end,
})
