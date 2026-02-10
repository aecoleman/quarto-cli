-- latex.lua
-- Copyright (C) 2020-2022 Posit Software, PBC

-- generates a set of options for a tColorBox
function tColorOptions(options) 

  local optionStr = ""
  local prepend = false
  local keyArray = {}
  for key in pairs(options) do
    table.insert(keyArray, key)
  end
  table.sort(keyArray)
  for i, k in ipairs(keyArray) do
    if (prepend) then
      optionStr = optionStr .. ', '
    end
    if options[k] ~= "" then
      optionStr = optionStr .. k .. '=' .. options[k]
    else
      optionStr = optionStr .. k
    end
    prepend = true
  end
  return optionStr

end
