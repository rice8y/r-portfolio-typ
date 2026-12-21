#import "/content/_prelude.typ": *

#show: project.with(
  title: "jstagefolio",
  description: "An unofficial, read-only Rust SDK for J-STAGE bibliographic metadata.",
  date: "2026-11-22",
  start_date: "2026-11-22",
  section: "projects",
  toc: false,
  languages: ("Rust",),
  links: (
    (label: "GitHub", url: "https://github.com/rice8y/jstagefolio"),
    (label: "crates.io", url: "https://crates.io/crates/jstagefolio"),
  ),
)

An *unofficial*, read-only Rust SDK for J-STAGE bibliographic metadata. Load local JaLC and Crossref data to explore articles, authors and journals, and generate BibTeX entries and formatted citations.

== Usage

Add `jstagefolio` to your project's `Cargo.toml` (MSRV is *1.89*). Building the bundled SQLite dependency requires a C compiler.

```toml
[dependencies]
jstagefolio = "0.1"
```

With a local JaLC metadata directory available, add the following to `src/main.rs` and run your application with `cargo run`.

```rust
use jstagefolio::Catalog;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let catalog = Catalog::open("data/jalc")?;
    if let Some(article) = catalog.get_article("10.1241/johokanri.41.678") {
        println!("{}", article.to_citation());
        print!("{}", article.to_bibtex());
        for credit in article.author_credits() {
            if let Some(name) = credit.author.name(article.language.as_deref()) {
                println!("{}", name.display_name());
            }
        }
    }
    Ok(())
}
```

== Working with snapshots

Look up articles by DOI. When a DOI appears in both sources, the catalog prefers JaLC metadata over Crossref. Use `Catalog::open_sources` to combine local files, archives, or directories into one snapshot.

Compare two snapshots with `old.diff(&new)` to find added, modified, and removed records. For larger collections, `DiskCatalog::diff` compares two SQLite catalogs without loading both into memory.

See the #link("https://docs.rs/jstagefolio/")[API documentation] and #link("https://github.com/rice8y/jstagefolio/tree/v0.1.0/examples")[examples].

== License

This project is distributed under #link("https://github.com/rice8y/jstagefolio/blob/main/LICENSE")[GPL-3.0-or-later]. See #link("https://github.com/rice8y/jstagefolio/blob/main/NOTICE")[NOTICE] for third-party licenses and attribution.
