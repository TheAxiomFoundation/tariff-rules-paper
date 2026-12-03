-- Preserve legacy HTML fragment #cb1-18 on literal 0 while keeping #cb1-1..#cb1-17 aligned with main.
function CodeBlock(el)
  if not quarto.doc.is_format("html") then
    return nil
  end
  if not el.text:match("terminated_ieepa_additional_ad_valorem_duty_rate") then
    return nil
  end
  local rendered = pandoc.write(pandoc.Pandoc({el}), "html", PANDOC_WRITER_OPTIONS)
  local updated, count = rendered:gsub(
    '(<span id="cb1%-17"><a href="#cb1%-17"[^>]*></a>)(%s*0)(</span>)',
    '%1<span id="cb1-18">%2</span>%3',
    1
  )
  if count ~= 1 then
    error("legacy-code-anchor.lua: expected #cb1-17 literal 0 line, replaced " .. tostring(count))
  end
  return pandoc.RawBlock("html", updated)
end
