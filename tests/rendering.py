"""Checks that the simulator draws what the addon's themes use as the game does, pictures can't be judged otherwise."""

import struct
import zlib
from pathlib import Path

import simulator
from simulator import Result

SCENE = simulator.SUPPORT / "rendering.lua"
WIDTH, HEIGHT = 840, 300
# what is compared: x of the one known to work, x of the one checked, y, width and height
PAIRS = {
    "sliced textures with SetTexCoord": (15, 215, 15, 170, 110),
    "rotated textures": (400, 600, 20, 88, 100),
    "repeating textures": (15, 215, 155, 130, 130),
    "the last letter of texts": (415, 615, 170, 190, 50),
}
# of the drawn pixels, for smoothed edges
TOLERANCE = 0.005


def read_png(file: Path) -> list[bytes]:
    """The rows of a PNG as the simulator writes it: 8 bits, RGB or RGBA, not interlaced. Returned as RGB."""
    content = file.read_bytes()
    at, packed = 8, b""
    while at < len(content):
        length, kind = struct.unpack(">I4s", content[at:at + 8])
        chunk = content[at + 8:at + 8 + length]
        if kind == b"IHDR":
            width, height, depth, color, _, _, interlaced = struct.unpack(">IIBBBBB", chunk)
        elif kind == b"IDAT":
            packed += chunk
        at += length + 12
    size = {2: 3, 6: 4}.get(color)
    if depth != 8 or not size or interlaced:
        raise simulator.CannotRun(f"{file} is another kind of PNG than expected.")
    data, stride = zlib.decompress(packed), width * size
    rows, above = [], bytearray(stride)
    for y in range(height):
        start = y * (stride + 1)
        method, row = data[start], bytearray(data[start + 1:start + 1 + stride])
        for i in range(stride):
            left, up = row[i - size] if i >= size else 0, above[i]
            corner = above[i - size] if i >= size else 0
            if method == 1:
                row[i] = (row[i] + left) & 255
            elif method == 2:
                row[i] = (row[i] + up) & 255
            elif method == 3:
                row[i] = (row[i] + (left + up) // 2) & 255
            elif method == 4:
                guess = left + up - corner
                best = min((abs(guess - left), 0, left), (abs(guess - up), 1, up), (abs(guess - corner), 2, corner))
                row[i] = (row[i] + best[2]) & 255
        above = row
        rows.append(bytes(v for i, v in enumerate(row) if i % size < 3))
    return rows


def difference(rows: list[bytes], first: int, second: int, y: int, width: int, height: int) -> float | None:
    """How many pixels differ for each one drawn, None when nothing is drawn."""
    differ = drawn = 0
    for row in rows[y:y + height]:
        for x in range(width):
            one, other = row[(first + x) * 3:(first + x) * 3 + 3], row[(second + x) * 3:(second + x) * 3 + 3]
            drawn += max(one) > 60
            differ += max(abs(a - b) for a, b in zip(one, other)) > 60
    return differ / drawn if drawn else None


def run(addon: Path) -> Result:
    picture = simulator.WORK / "sim" / "rendering.png"
    picture.unlink(missing_ok=True)
    result = simulator.run("rendering", simulator.with_support(SCENE, {}),
                           ["screenshot", "--png", "--crop", f"{WIDTH}x{HEIGHT}+0+0", "-o", "/out/rendering.png"], addon=addon)
    if not picture.is_file() or "AT-RENDERING finished" not in result.output:
        result.passed, result.reason = False, result.reason or "did not finish"
        return result
    rows = read_png(picture)
    wrong = []
    for name, area in PAIRS.items():
        share = difference(rows, *area)
        if share is None:
            wrong.append(f"{name}: nothing was drawn")
        elif share > TOLERANCE:
            wrong.append(f"{name}: {share:.0%} of the drawn pixels differ")
    if "justified LEFT" not in result.output:
        wrong.append("the justification of texts is lost with SetFontObject")
    result.passed, result.reason, result.errors = not wrong, "the simulator draws differently from the game" if wrong else "", wrong
    return result
