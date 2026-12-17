"""Bundle the exact rendered background with a scalable animated signature."""
from base64 import b64encode
from pathlib import Path
from subprocess import check_output

profile = Path(__file__).resolve().parent / "profile"
source = (profile / "formnil.svg").read_text()
start = source.index('<g id="wordmark"')
end = source.index('<g font-family', start)
background = source[:start] + source[end:]
png = check_output(["rsvg-convert", "-w", "2400"], input=background.encode())
header = source[:source.index("<defs>")]
image = '<image width="1200" height="410" xlink:href="data:image/png;base64,' + b64encode(png).decode() + '"/>'
(profile / "formnil-motion.svg").write_text(header + image + "\n  " + source[start:end] + "</svg>\n")
