-- Applied to the revealjs (slides) format only. Keeps the .qmd sources clean:
--  * every theorem, definition, example, exercise, proof and code cell starts a new slide
--  * "Facilitator note" callouts become speaker notes (press S in the deck)
--  * collapsed solution callouts become click-to-reveal fragments
--  * pure plotting code is hidden on slides (the figure is shown; code stays in the HTML page)
-- Add the class .keep-together to any block to stop it from starting a new slide.

local labels = { thm = "Theorem", def = "Definition", exm = "Worked example", exr = "Exercise" }
local hide_code = { ["fig-ellipse"]=true, ["fig-spectrum"]=true, ["fig-binom"]=true,
                    ["fig-ll"]=true, ["fig-fit"]=true, ["fig-resid"]=true }
local slide_output = { ["fig-compress"]=true, ["fig-iris"]=true }

local function strip_code(div)
  local kept = pandoc.List()
  for _, x in ipairs(div.content) do
    if not (x.t == "CodeBlock" and x.classes:includes("cell-code")) then kept:insert(x) end
  end
  div.content = kept
end

function Pandoc(doc)
  local out, prev = pandoc.List(), nil
  for _, b in ipairs(doc.blocks) do
    local title = nil
    if b.t == "Div" then
      if b.classes:includes("facilitator") then
        local body = pandoc.List()
        for i, x in ipairs(b.content) do
          if not (i == 1 and x.t == "Header") then body:insert(x) end
        end
        b = pandoc.Div(body, pandoc.Attr("", {"notes"}))
      elseif b.classes:includes("callout-tip") and b.attributes["collapse"] == "true" then
        b.attributes["collapse"] = nil
        b = pandoc.Div({ b }, pandoc.Attr("", {"fragment"}))
      else
        local prefix = b.identifier:match("^(%a+)%-")
        if prefix and labels[prefix] then title = labels[prefix]
        elseif b.classes:includes("proof") then title = "Proof"
        elseif b.classes:includes("cell") then
          if hide_code[b.identifier] then strip_code(b); title = "Figure" else title = "In Python" end
          if slide_output[b.identifier] then b.attributes["output-location"] = "slide" end
        end
        if b.classes:includes("keep-together") then title = nil end
      end
    end
    local starts_slide = prev ~= nil and prev.t == "Header" and prev.level <= 2
    if title and not starts_slide then out:insert(pandoc.Header(2, pandoc.Str(title))) end
    out:insert(b)
    prev = b
  end
  doc.blocks = out
  return doc
end
