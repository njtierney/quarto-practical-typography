-- Ship the bundled fonts as an HTML dependency, so Quarto copies fonts.css and
-- the font files into the same libs/ folder and the relative url()s resolve on
-- every page, including website pages in subfolders.

local fonts = {
  "fonts/xcharter/XCharter-Roman.woff2",
  "fonts/xcharter/XCharter-Italic.woff2",
  "fonts/xcharter/XCharter-Bold.woff2",
  "fonts/xcharter/XCharter-BoldItalic.woff2",
  "fonts/plex-sans/IBMPlexSans-Light.woff2",
  "fonts/plex-sans/IBMPlexSans-LightItalic.woff2",
  "fonts/plex-sans/IBMPlexSans-Regular.woff2",
  "fonts/plex-sans/IBMPlexSans-Italic.woff2",
  "fonts/plex-sans/IBMPlexSans-SemiBold.woff2",
  "fonts/plex-mono/IBMPlexMono-Regular.woff2",
  "fonts/plex-mono/IBMPlexMono-Italic.woff2",
  "fonts/plex-mono/IBMPlexMono-SemiBold.woff2",
}

-- The Bitstream licence asks for its notice to stay with every copy of the
-- fonts, so the licence files travel into the output with them.
local licences = {
  { name = "XCharter-README.txt", path = "fonts/xcharter/README-XCharter.txt" },
  { name = "IBMPlexSans-LICENSE.txt", path = "fonts/plex-sans/LICENSE.txt" },
  { name = "IBMPlexMono-LICENSE.txt", path = "fonts/plex-mono/LICENSE.txt" },
}

local function add_fonts()
  if not quarto.doc.is_format("html:js") then
    return
  end
  local resources = {}
  for _, path in ipairs(fonts) do
    table.insert(resources, path)
  end
  for _, file in ipairs(licences) do
    table.insert(resources, file)
  end
  quarto.doc.add_html_dependency({
    name = "practical-typography-fonts",
    version = "0.1.0",
    stylesheets = { "fonts.css" },
    resources = resources,
  })
end

return {
  { Meta = function(meta) add_fonts() end },
}
