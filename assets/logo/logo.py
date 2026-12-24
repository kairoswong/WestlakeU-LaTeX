#!/usr/bin/env python3

from pathlib import Path

AXIS = 250.9508
VIEWBOX = (212.7803, 395.896, 76.341, 76.536)
BLUE = "#00498F"
ORANGE = "#F18B1C"

LEFT = (
    ("M", 0, 0),
    ("C", -3.273, -2.653, -7.373, -4.127, -11.668, -4.127),
    ("C", -21.898, -4.127, -30.217, 4.192, -30.217, 14.422),
    ("L", -30.217, 49.431),
    ("L", -20.128, 49.431),
    ("L", -20.128, 14.422),
    ("C", -20.128, 9.756, -16.335, 5.962, -11.668, 5.962),
    ("C", -11.032, 5.962, -10.401, 6.032, -9.792, 6.174),
    ("C", -7.198, 3.286, -3.824, 1.115, 0, 0),
)
LEFT_TRANSFORM = "matrix(1,0,0,-1,245.0085,468.3047)"

CENTER = (
    ("M", 0, 0),
    ("V", -29.131),
    ("C", 0, -34.223, -2.063, -38.843, -5.398, -42.198),
    ("C", -7.927, -44.742, -11.185, -46.559, -14.825, -47.306),
    ("C", -16.028, -47.551, -17.274, -47.682, -18.551, -47.682),
    ("C", -19.825, -47.682, -21.071, -47.551, -22.277, -47.306),
    ("C", -25.918, -46.559, -29.176, -44.742, -31.702, -42.198),
    ("C", -35.036, -38.843, -37.1, -34.223, -37.1, -29.131),
    ("L", -37.1, 0),
    ("L", -27.008, 0),
    ("L", -27.008, -29.131),
    ("C", -27.008, -33.794, -23.214, -37.591, -18.551, -37.591),
    ("C", -13.885, -37.591, -10.092, -33.794, -10.092, -29.131),
    ("L", -10.092, 0),
    ("Z",),
)
CENTER_TRANSFORM = "matrix(1,0,0,-1,269.5027,418.87403)"

ORANGE_PATH = (
    ("M", 0, 0),
    ("L", -3.896, 9.308),
    ("C", 8.395, 14.453, 21.435, 17.061, 34.861, 17.061),
    ("C", 47.853, 17.061, 60.498, 14.614, 72.445, 9.789),
    ("L", 68.666, 0.434),
    ("C", 57.925, 4.771, 46.552, 6.971, 34.861, 6.971),
    ("C", 22.779, 6.971, 11.05, 4.626, 0, 0),
)
ORANGE_TRANSFORM = "matrix(1,0,0,-1,216.6763,412.957)"


def fmt(value: float) -> str:
    text = f"{value:.4f}".rstrip("0").rstrip(".")
    return text or "0"


def path_data(commands: tuple[tuple[object, ...], ...]) -> str:
    parts = []
    for command in commands:
        name, *values = command
        parts.append(str(name))
        parts.extend(fmt(float(value)) for value in values)
    return " ".join(parts)


def build_svg() -> str:
    x, y, width, height = VIEWBOX
    mirror_offset = 2 * AXIS
    return (
        '<svg xmlns="http://www.w3.org/2000/svg" '
        f'viewBox="{fmt(x)} {fmt(y)} {fmt(width)} {fmt(height)}" '
        f'width="{fmt(width)}" height="{fmt(height)}" '
        'role="img" aria-label="Westlake University mark">\n'
        '  <title>Westlake University mark</title>\n'
        f'  <path fill="{ORANGE}" transform="{ORANGE_TRANSFORM}" '
        f'd="{path_data(ORANGE_PATH)}"/>\n'
        f'  <defs><path id="blue-left" fill="{BLUE}" '
        f'transform="{LEFT_TRANSFORM}" d="{path_data(LEFT)}"/></defs>\n'
        '  <use href="#blue-left"/>\n'
        f'  <use href="#blue-left" transform="translate({fmt(mirror_offset)} 0) scale(-1 1)"/>\n'
        f'  <path fill="{BLUE}" transform="{CENTER_TRANSFORM}" '
        f'd="{path_data(CENTER)}"/>\n'
        '</svg>\n'
    )


def main() -> None:
    output = Path(__file__).resolve().with_name("westlakeu-logo.svg")
    output.write_text(build_svg(), encoding="utf-8")
    print(f"Wrote {output}")


if __name__ == "__main__":
    main()
