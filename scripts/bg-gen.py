from PIL import Image, ImageDraw, ImageFont

FONT = '/home/elco/Dev/dotfiles/fonts/MapleMono-NF-patch/MapleMono-NF-Regular.ttf'

pat = [":3....",
       "......",
       "...:3.",
       "......"]

BG, FG = (0x54, 0x54, 0x54), (0x65, 0x65, 0x65)   # fond #545454, texte #656565

f = ImageFont.truetype(FONT, 14)
cell_width = round(f.getlength('M'))
asc, desc = f.getmetrics()
cell_height = asc + desc - 2

tile = Image.new('RGB', (cell_width * len(pat[0]), cell_height * len(pat)), BG)   # 48×72
d = ImageDraw.Draw(tile)
for y, row in enumerate(pat):
  for x, c in enumerate(row):
      if c != '.':
          d.text((x * cell_width, y * cell_height), c, font=f, fill=FG)

tile.save('/home/elco/Dev/dotfiles/ascii-gray.png')
