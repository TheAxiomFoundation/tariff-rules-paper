-- Alias the zero line after Quarto renders and numbers all code blocks together.
local excerpt = '<span class="co"># source: overlays/ieepa/termination.yaml@dbf09f44 (rulespec-us, excerpt)</span>'

local function move_accent_style(html)
  -- Keep the title template's theme override after the stylesheets, in the head.
  local accents
  html = html:gsub(
    "(<main[^>]*>%s*)(<style>%s*:root%s*{%s*%-%-color%-accent:[^}]+}%s*</style>)%s*",
    function(main, style)
      accents = style
      return main
    end,
    1
  )
  if accents then
    html = html:gsub("</head>", function() return accents .. "\n</head>" end, 1)
  end
  return html
end

local function update_html(path)
  local input = assert(io.open(path, "rb"))
  local html = move_accent_style(assert(input:read("*a")))
  assert(input:close())

  local _, comment_end = html:find(excerpt, 1, true)
  assert(comment_end, "Missing highlighted IEEPA termination excerpt")
  local code_end = assert(html:find("</code>", comment_end + 1, true), "Unclosed termination excerpt")
  assert(not html:find('id="cb1-18"', 1, true), "Legacy fragment #cb1-18 already exists")

  local lines = html:sub(comment_end + 1, code_end - 1)
  local updated, count = lines:gsub(
    '(<span id="cb1%-17"><a href="#cb1%-17"[^>]*></a>)(        0)(</span>)$',
    '%1<span id="cb1-18">%2</span>%3',
    1
  )
  assert(count == 1, "Expected #cb1-17 to end the termination excerpt with literal 0")

  local output = assert(io.open(path, "wb"))
  assert(output:write(html:sub(1, comment_end), updated, html:sub(code_end)))
  assert(output:close())
end

local outputs = os.getenv("QUARTO_PROJECT_OUTPUT_FILES") or ""
for path in outputs:gmatch("[^\r\n]+") do
  if path:match("%.html$") then
    update_html(path)
  end
end
