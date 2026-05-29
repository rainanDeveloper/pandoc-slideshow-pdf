build:
	pandoc slide.md --lua-filter=slide-filter.lua -s -c slide.css -o index.html

serve:
	npx serve .
