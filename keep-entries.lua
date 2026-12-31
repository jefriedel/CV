-- keep-entries.lua
-- Keeps each CV entry on one page.
--
-- typstcv::resume_entry() writes a raw Typst block in which every entry is a
-- `#resume-entry(...)` call, optionally followed by a `#resume-item[...]` list
-- of details. Typst sees those as two separate pieces and may put a page break
-- between them, or inside the details list. This filter wraps each entry and
-- its details in `#block(breakable: false)[...]` so they move together.

local function wrap(lines)
  return "#block(breakable: false, width: 100%)[\n"
    .. table.concat(lines, "\n")
    .. "\n]"
end

function RawBlock(el)
  if el.format ~= "typst" or not el.text:find("#resume%-entry") then
    return nil
  end

  local out, current = {}, nil

  local function flush()
    if current then
      table.insert(out, wrap(current))
      current = nil
    end
  end

  for line in (el.text .. "\n"):gmatch("(.-)\n") do
    if line:match("^#resume%-entry%(") then
      -- A new entry starts: close the previous one.
      flush()
      current = { line }
    elseif current then
      -- Details list or continuation lines belong to the current entry.
      table.insert(current, line)
    else
      table.insert(out, line)
    end
  end
  flush()

  el.text = table.concat(out, "\n")
  return el
end
