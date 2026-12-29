from pathlib import Path

source = Path("Flat_Dark_Theme.theme")
target = Path("Oxblood.theme")

overrides = {
    "name": "Oxblood",

    # Interface
    "system.color.bg.control": "#242424",
    "system.color.bg.view": "#151515",
    "system.color.bg.border": "#363336",
    "system.color.bg.tooltip": "#363336",
    "system.color.bg.selected.view": "#803B46",

    "system.color.fg.control": "#D2D2D2",
    "system.color.fg.view": "#D2D2D2",
    "system.color.fg.tooltip": "#D2D2D2",
    "system.color.fg.selected.view": "#FFFFFF",
    "system.color.fg.disabled": "#858585",

    # Application surfaces
    "color.bg": "#151515",
    "color.fg": "#D2D2D2",
    "color.bg.currentline": "#242424",
    "color.bg.selection": "#452831",
    "color.bg.highlight": "#453B2C",
    "color.bg.header.inactive": "#363336",
    "color.bg.table.row": "#151515",
    "color.bg.table.row.alternate": "#202020",

    # Search highlighting
    "color.bg.find.highlight": "#453B2C",
    "color.bg.find.highlight.active": "#803B46",
    "color.bg.byteviewer.highlight": "#453B2C",

    # Decompiler
    "color.fg.decompiler": "#D2D2D2",
    "color.fg.decompiler.keyword": "#C77B87",
    "color.fg.decompiler.comment": "#858585",
    "color.fg.decompiler.variable": "#D2D2D2",
    "color.fg.decompiler.constant": "#C3A678",
    "color.fg.decompiler.type": "#91A9AE",
    "color.fg.decompiler.function": "#B9A9C4",
    "color.fg.decompiler.error": "#E28B8B",

    "color.bg.decompiler.current.variable": "#453B2C",
    "color.bg.decompiler.highlights.default": "#453B2C",
    "color.bg.decompiler.highlights.find": "#453B2C",
    "color.bg.decompiler.highlights.find.active": "#54323A",

    # Assembly listing
    "color.fg.listing.address": "#858585",
    "color.fg.listing.bytes": "#A1A1A1",
    "color.fg.listing.mnemonic": "#C77B87",
    "color.fg.listing.register": "#91A9AE",
    "color.fg.listing.constant": "#C3A678",
    "color.fg.listing.function": "#B9A9C4",
    "color.fg.listing.comment": "#858585",
    "color.fg.listing.string": "#9DAE91",

    # Typography
    "system.font.control": "Noto Sans-PLAIN-10",
    "system.font.view": "Noto Sans-PLAIN-10",
    "system.font.menu": "Noto Sans-PLAIN-10",
    "font.monospaced": "JetBrains Mono-PLAIN-11",
    "font.listing": "JetBrains Mono-PLAIN-11",
    "font.decompiler": "JetBrains Mono-PLAIN-11",
}

output = []
matched = set()

for line in source.read_text().splitlines():
    if "=" in line:
        raw_key, _, value = line.partition("=")
        key = raw_key.strip()

        for prefix in ("[color]", "[font]"):
            if key.startswith(prefix):
                key = key[len(prefix):]

        if key in overrides:
            line = f"{raw_key.strip()} = {overrides[key]}"
            matched.add(key)

    output.append(line)

target.write_text("\n".join(output) + "\n")

print(f"Generated {target}")
print(f"Applied {len(matched)} overrides")

for key in sorted(overrides.keys() - matched):
    print(f"Skipped unavailable property: {key}")
