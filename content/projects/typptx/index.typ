#import "/content/_prelude.typ": *

#show: project.with(
  title: "typptx",
  description: "A command-line tool that converts between Typst and PowerPoint while keeping content editable.",
  date: "2026-10-02",
  updated: "2026-12-04",
  start_date: "2026-10-02",
  section: "projects",
  toc: false,
  languages: ("Rust",),
  links: (
    (label: "GitHub", url: "https://github.com/rice8y/typptx"),
    (label: "crates.io", url: "https://crates.io/crates/typptx"),
  ),
)

#img("/images/projects/typptx/logo.svg", alt: "Typptx")

Typptx converts Typst documents to editable PowerPoint presentations and imports PowerPoint slides as Touying or plain Typst source.

== Typst to PowerPoint

- Editable text, lists, and tables
- Native click animations for Touying and Polylux overlays
- Editable vector shapes from Typst and CeTZ drawings
- Editable Office Math or Typst-rendered SVG equations
- SVG and PDF images with vector graphics preserved
- Hyperlinks and speaker notes
- Font embedding with support for variable fonts
- Shared slide masters for repeated backgrounds and decorations

== PowerPoint to Typst

By default, Typptx generates a Touying 0.8.0 presentation with a reusable theme in `theme/`. Edit `theme/typography.typ` to adjust fonts, sizes, and spacing. Images and embedded fonts go in `assets/`.

Text reflows by default, while diagrams and ambiguous layouts retain their coordinates. Use `--typst-layout fixed` to keep the original positions throughout.

== Installation

=== From crates.io

Requires Rust 1.93+ and a C++17 compiler (MSVC on Windows). HarfBuzz is bundled in the crate.

```sh
cargo install typptx --version 0.2.5 --locked
```

=== From prebuilt binaries

Download a binary from #link("https://github.com/rice8y/typptx/releases/tag/v0.2.5")[Releases (v0.2.5)] and add the executable to your `PATH`.

- macOS: Apple Silicon / Intel
- Linux: x86_64, glibc 2.35+
- Windows: x86_64

=== From source

```sh
git clone --branch v0.2.5 https://github.com/rice8y/typptx.git
cd typptx
cargo install --path . --locked
```

== Usage

```sh
typptx slides.typ -o slides.pptx
typptx slides.pptx -o imported.typ
typptx slides.pptx -o imported.typ --compile
```

#table(
  columns: (auto, 1fr),
  inset: 8pt,
  align: (left, left),

  table.header([*Option*], [*Description*]),

  [`--math-format office|svg`],
  [Editable Office Math (default) or SVG equations],

  [`--animations native|slides`],
  [Click animations (default) or separate static slides for each overlay],

  [`--image-dpi DPI`],
  [Limit embedded image resolution],

  [`--root PATH`],
  [Typst project root],

  [`--font-path PATH`],
  [Additional font directory],

  [`--input KEY=VALUE`],
  [Typst `sys.inputs` value],

  [`--report PATH`],
  [JSON diagnostics],

  [`--strict`],
  [Fail on any diagnostic],

  [`--allow-image-fallback`],
  [Export only unsupported content as images and report each fallback],

  [`--typst-format touying|plain`],
  [Import as Touying (default) or package-free Typst],

  [`--typst-layout reflow|fixed`],
  [Reconstruct the flow layout (default) or preserve source coordinates],

  [`--compile`],
  [Compile the imported Typst source to PDF using the extracted fonts],

  [`--skip-unsupported`],
  [Allow the importer to omit unsupported content and report omissions],
)

See `typptx --help` for all options.

== Limitations

- Layout and typography may differ from the source. Reflow can push content beyond slide boundaries.
- All Typst input pages must have the same dimensions.
- Centered or complex lists use separate text boxes without automatic renumbering. Complex table cells may also use separate objects.
- Inline graphics and highlights do not follow text edits.
- Rotated and simple horizontally reflected tables use editable text and shapes instead of table cells.
- Other table transforms and some equations require image fallback. Enable it with `--allow-image-fallback`.
- Fonts that cannot be embedded must be installed locally.
- Animations use discrete states. Changed content uses separate objects that overlap in editing and print views and must be edited independently.
- Links target slides, not individual animation steps.

== License

This project is distributed under the MIT License. See #link("https://github.com/rice8y/typptx/blob/main/LICENSE")[LICENSE] for details.
