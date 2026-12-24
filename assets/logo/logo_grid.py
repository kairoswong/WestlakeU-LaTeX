#!/usr/bin/env python3

from __future__ import annotations

from pathlib import Path

from logo import (
    AXIS,
    BLUE,
    CENTER,
    CENTER_TRANSFORM,
    LEFT,
    LEFT_TRANSFORM,
    ORANGE,
    ORANGE_PATH,
    ORANGE_TRANSFORM,
    VIEWBOX,
    fmt,
    path_data,
)

CANVAS = 960
MARK_SCALE = 5.8
GRID = "#A6A6A6"

HANDBOOK_MARK_BOUNDS = (1335.7418, 154.8571, 1585.0748, 404.8272)

GUIDE_PATHS = (
    "M 1774.1099 154.8584 L 932.2198 154.8584",
    "M 1774.1099 210.5801 L 932.2198 210.5801",
    "M 1774.1099 229.9062 L 932.2198 229.9062",
    "M 1774.1099 404.8320 L 932.2198 404.8320",
    "M 1335.7422 -16.2207 L 1335.7422 665.2923",
    "M 1342.3071 -16.2207 L 1342.3071 665.2923",
    "M 1375.3306 -16.2207 L 1375.3306 665.2923",
    "M 1399.8330 -16.2207 L 1399.8330 665.2923",
    "M 1432.8306 -16.2207 L 1432.8306 665.2923",
    "M 1487.9971 -16.2207 L 1487.9971 665.2923",
    "M 1520.9961 -16.2207 L 1520.9961 665.2923",
    "M 1545.4971 -16.2207 L 1545.4971 665.2923",
    "M 1578.5225 -16.2207 L 1578.5225 665.2923",
    "M 1585.0752 -16.2207 L 1585.0752 665.2923",
    (
        "M 1788.6987 481.0176 C 1788.6987 661.1496 1642.6727 807.1756 "
        "1462.5398 807.1756 C 1282.4067 807.1756 1136.3807 661.1496 "
        "1136.3807 481.0176 C 1136.3807 300.8836 1282.4067 154.8586 "
        "1462.5398 154.8586 C 1642.6727 154.8586 1788.6987 300.8836 "
        "1788.6987 481.0176"
    ),
    (
        "M 1761.0537 486.1426 C 1761.0537 651.0076 1627.4047 784.6576 "
        "1462.5397 784.6576 C 1297.6747 784.6576 1164.0256 651.0076 "
        "1164.0256 486.1426 C 1164.0256 321.2786 1297.6747 187.6286 "
        "1462.5397 187.6286 C 1627.4047 187.6286 1761.0537 321.2786 "
        "1761.0537 486.1426"
    ),
    (
        "M 1487.9971 325.0840 C 1487.9971 340.3180 1475.6471 352.6670 "
        "1460.4141 352.6670 C 1445.1801 352.6670 1432.8301 340.3180 "
        "1432.8301 325.0840 C 1432.8301 309.8510 1445.1801 297.5010 "
        "1460.4141 297.5010 C 1475.6471 297.5010 1487.9971 309.8510 "
        "1487.9971 325.0840"
    ),
    (
        "M 1520.9961 325.0508 C 1520.9961 358.5088 1493.8721 385.6328 "
        "1460.4141 385.6328 C 1426.9561 385.6328 1399.8331 358.5088 "
        "1399.8331 325.0508 C 1399.8331 291.5928 1426.9561 264.4698 "
        "1460.4141 264.4698 C 1493.8721 264.4698 1520.9961 291.5928 "
        "1520.9961 325.0508"
    ),
    (
        "M 1521.0005 291.8877 L 1521.0005 325.0467 C 1521.0005 341.6767 "
        "1514.2605 356.7677 1503.3705 367.7277 C 1495.1105 376.0367 "
        "1484.4705 381.9667 1472.5804 384.4077 C 1468.6505 385.2067 "
        "1464.5804 385.6377 1460.4105 385.6377 C 1456.2505 385.6377 "
        "1452.1805 385.2067 1448.2405 384.4077 C 1436.3505 381.9667 "
        "1425.7104 376.0367 1417.4604 367.7277 C 1406.5704 356.7677 "
        "1399.8304 341.6767 1399.8304 325.0467 L 1399.8304 291.8877 "
        "C 1407.1405 278.5367 1418.7505 267.8667 1432.7905 261.7377 "
        "C 1441.2405 258.0367 1450.5905 255.9877 1460.4105 255.9877 "
        "C 1470.2405 255.9877 1479.5804 258.0367 1488.0405 261.7377 "
        "C 1502.0804 267.8667 1513.6904 278.5367 1521.0005 291.8877"
    ),
    (
        "M 1430.6074 344.1572 C 1430.6074 359.4402 1418.2174 371.8292 "
        "1402.9344 371.8292 C 1387.6514 371.8292 1375.2625 359.4402 "
        "1375.2625 344.1572 C 1375.2625 328.8742 1387.6514 316.4842 "
        "1402.9344 316.4842 C 1418.2174 316.4842 1430.6074 328.8742 "
        "1430.6074 344.1572"
    ),
    (
        "M 1463.4697 344.0215 C 1463.4697 377.4795 1436.3457 404.6015 "
        "1402.8877 404.6015 C 1369.4297 404.6015 1342.3068 377.4795 "
        "1342.3068 344.0215 C 1342.3068 310.5635 1369.4297 283.4395 "
        "1402.8877 283.4395 C 1436.3457 283.4395 1463.4697 310.5635 "
        "1463.4697 344.0215"
    ),
    (
        "M 1545.5664 344.2178 C 1545.5664 359.4958 1533.1814 371.8808 "
        "1517.9034 371.8808 C 1502.6254 371.8808 1490.2404 359.4958 "
        "1490.2404 344.2178 C 1490.2404 328.9408 1502.6254 316.5558 "
        "1517.9034 316.5558 C 1533.1814 316.5558 1545.5664 328.9408 "
        "1545.5664 344.2178"
    ),
    (
        "M 1578.6035 344.0215 C 1578.6035 377.4795 1551.4795 404.6015 "
        "1518.0215 404.6015 C 1484.5635 404.6015 1457.4406 377.4795 "
        "1457.4406 344.0215 C 1457.4406 310.5635 1484.5635 283.4395 "
        "1518.0215 283.4395 C 1551.4795 283.4395 1578.6035 310.5635 "
        "1578.6035 344.0215"
    ),
    (
        "M 1529.4771 325.0508 C 1529.4771 363.1938 1498.5570 394.1138 "
        "1460.4141 394.1138 C 1422.2721 394.1138 1391.3521 363.1938 "
        "1391.3521 325.0508 C 1391.3521 286.9088 1422.2721 255.9878 "
        "1460.4141 255.9878 C 1498.5570 255.9878 1529.4771 286.9088 "
        "1529.4771 325.0508"
    ),
    "M 1348.3320 210.2588 L 1248.0110 -26.0852",
    "M 1348.3320 210.2588 L 1348.3320 -16.2202",
    "M 1327.5673 161.3397 A 53.1437 53.1437 0 0 1 1348.3320 157.1151",
    "M 1572.9209 155.5584 A 53.1437 53.1437 0 0 1 1593.6859 159.7831",
    "M 1572.9209 208.7021 L 1572.9209 -16.2199",
    "M 1572.9209 208.7021 L 1680.3899 -44.4779",
)


view_x, view_y, view_width, view_height = VIEWBOX
left, top, right, bottom = HANDBOOK_MARK_BOUNDS
mark_x = CANVAS / 2 - MARK_SCALE * (view_x + view_width / 2)
mark_y = CANVAS / 2 - MARK_SCALE * (view_y + view_height / 2)
scale_x = MARK_SCALE * view_width / (right - left)
scale_y = MARK_SCALE * view_height / (bottom - top)
offset_x = mark_x + MARK_SCALE * view_x - scale_x * left
offset_y = mark_y + MARK_SCALE * view_y - scale_y * top
MARK_TRANSFORM = (
    f"translate({fmt(mark_x)} {fmt(mark_y)}) scale({fmt(MARK_SCALE)})"
)
GUIDE_TRANSFORM = (
    f"matrix({fmt(scale_x)} 0 0 {fmt(scale_y)} "
    f"{fmt(offset_x)} {fmt(offset_y)})"
)


def build_svg() -> str:
    guides = "\n".join(
        f'    <path d="{path}"/>' for path in GUIDE_PATHS
    )
    stroke_width = 1.8 / scale_x
    label_font_size = 26 / scale_x

    mirror_offset = 2 * AXIS
    mark = f'''    <g transform="{MARK_TRANSFORM}">
      <path fill="{ORANGE}" transform="{ORANGE_TRANSFORM}" d="{path_data(ORANGE_PATH)}"/>
      <defs><path id="blue-left-grid" fill="{BLUE}" transform="{LEFT_TRANSFORM}" d="{path_data(LEFT)}"/></defs>
      <use href="#blue-left-grid"/>
      <use href="#blue-left-grid" transform="translate({fmt(mirror_offset)} 0) scale(-1 1)"/>
      <path fill="{BLUE}" transform="{CENTER_TRANSFORM}" d="{path_data(CENTER)}"/>
    </g>'''

    return f'''<svg xmlns="http://www.w3.org/2000/svg" width="{CANVAS}" height="{CANVAS}" viewBox="0 0 {CANVAS} {CANVAS}" role="img" aria-labelledby="title desc">
  <title id="title">Westlake University mark construction grid</title>
  <desc id="desc">Official Bézier mark with the handbook construction grid, center axes, circles and 23 degree guide rays.</desc>
  <rect width="100%" height="100%" fill="#FFFFFF"/>
  <g id="mark" fill-rule="nonzero">
{mark}
  </g>
  <g transform="{GUIDE_TRANSFORM}" fill="{GRID}" font-family="Arial, sans-serif" font-size="{fmt(label_font_size)}">
    <text x="1304.9" y="178.8">23°</text>
    <text x="1599.8" y="178.8">23°</text>
  </g>
  <g id="construction-guides" transform="{GUIDE_TRANSFORM}" fill="none" stroke="{GRID}" stroke-width="{fmt(stroke_width)}" stroke-linecap="round" stroke-linejoin="round" stroke-dasharray="4 2" opacity="1">
{guides}
  </g>
</svg>
'''


def main() -> None:
    output = Path(__file__).resolve().with_name("westlakeu-logo-grid.svg")
    output.write_text(build_svg(), encoding="utf-8")
    print(f"Wrote {output}")


if __name__ == "__main__":
    main()
