-- First-line indents in PDF output: every paragraph is indented except the
-- first of the document and the first after a heading, where Butterick calls
-- the indent optional. Rule 17.
-- https://practicaltypography.com/first-line-indents.html
--
-- LaTeX already indents everything except the paragraph after a heading, so it
-- only needs \noindent on the first paragraph. Typst indents a paragraph only
-- when it follows another paragraph, so a paragraph after a list, table,
-- quotation, code block or callout gets its indent added here.
--
-- This runs at post-render, once Quarto has dropped content hidden from this
-- format and turned callouts into Typst code.

-- Matches first-line-indent in typst-template.typ.
local typst_indent = "#h(1.5em);"

-- Pandoc writes a Div with no identifier without any wrapper, so Typst sees
-- the Div's last block.
local function last_visible(block)
  while block and block.t == "Div" and block.identifier == "" do
    block = block.content[#block.content]
  end
  return block
end

-- Typst already gets the indent right after a paragraph or a heading.
local function text_or_heading(block)
  if block.t == "Header" then
    return true
  end
  if block.t ~= "Para" and block.t ~= "Plain" then
    return false
  end
  -- Quarto writes tables, figures and callouts as raw Typst code in a Plain.
  for _, inline in ipairs(block.content) do
    if inline.t ~= "RawInline" and inline.t ~= "Space" and inline.t ~= "SoftBreak" then
      return true
    end
  end
  return false
end

local function typst_indents(doc)
  for i = 2, #doc.blocks do
    local prev = last_visible(doc.blocks[i - 1])
    if doc.blocks[i].t == "Para" and prev and not text_or_heading(prev) then
      doc.blocks[i].content:insert(1, pandoc.RawInline("typst", typst_indent))
    end
  end
  return doc
end

local function latex_first_paragraph(doc)
  if doc.blocks[1] and doc.blocks[1].t == "Para" then
    doc.blocks[1].content:insert(1, pandoc.RawInline("latex", "\\noindent "))
  end
  return doc
end

if quarto.doc.is_format("latex") then
  return { { Pandoc = latex_first_paragraph } }
elseif quarto.doc.is_format("typst") then
  return { { Pandoc = typst_indents } }
end
return {}
