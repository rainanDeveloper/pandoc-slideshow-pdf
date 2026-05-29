function Pandoc(doc)
  local slides = {}
  local current = {}

  for _, block in ipairs(doc.blocks) do
    if block.t == 'HorizontalRule' then
      table.insert(slides, current)
      current = {}
    else
      table.insert(current, block)
    end
  end
  table.insert(slides, current)

  local new_blocks = {}
  for _, slide_blocks in ipairs(slides) do
    table.insert(new_blocks, pandoc.Div(slide_blocks, {class = 'slide'}))
  end

  doc.blocks = new_blocks
  return doc
end
