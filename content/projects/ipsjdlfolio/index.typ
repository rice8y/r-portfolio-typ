#import "/content/_prelude.typ": *

#show: project.with(
  title: "ipsjdlfolio",
  description: "An unofficial, read-only Rust SDK for the IPSJ Digital Library (情報学広場).",
  date: "2026-11-23",
  start_date: "2026-11-23",
  section: "projects",
  toc: false,
  languages: ("Rust",),
  links: (
    (label: "GitHub", url: "https://github.com/rice8y/ipsjdlfolio"),
    (label: "crates.io", url: "https://crates.io/crates/ipsjdlfolio"),
  ),
)

An *unofficial*, read-only Rust SDK for the IPSJ Digital Library (情報学広場). Load local JPCOAR and JaLC bibliographic metadata to explore publications, authors and series, and generate BibTeX entries and formatted citations.

== Usage

Add `ipsjdlfolio` to your project's `Cargo.toml` (MSRV is *1.89*). Building the default SQLite feature requires a C compiler.

```toml
[dependencies]
ipsjdlfolio = "0.1"
```

With local metadata available, add the following to `src/main.rs` and run your application with `cargo run`.

```rust
use ipsjdlfolio::Catalog;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let catalog = Catalog::open("data/ipsj")?;
    if let Some(article) = catalog.get_article("2000998")? {
        println!("{}", article.to_citation());
        print!("{}", article.to_bibtex());
        for credit in article.author_credits() {
            if let Some(name) = credit.author().name(article.language.as_deref()) {
                println!("{}", name.literal);
            }
        }
    }
    Ok(())
}
```

== Working with snapshots

Look up publications by IPSJ record ID, then follow the author credits to explore related records. Use `Catalog::open_sources` to combine local files, archives, or directories into one snapshot.

Compare two snapshots with `old.diff(&new)` to find added, modified, and removed records. For larger collections, `DiskCatalog::diff` compares two SQLite catalogs without loading both into memory.

See the #link("https://docs.rs/ipsjdlfolio/")[API documentation] and #link("https://github.com/rice8y/ipsjdlfolio/tree/v0.1.0/examples")[examples].

== License

This project is distributed under #link("https://github.com/rice8y/ipsjdlfolio/blob/main/LICENSE")[GPL-3.0-or-later].
