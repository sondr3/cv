<h1 align="center">cv</h1>

<p align="center">
   <a href="https://github.com/sondr3/cv/actions"><img alt="GitHub Actions Status" src="https://github.com/sondr3/cv/workflows/pipeline/badge.svg" /></a>
   <br />
</p>

<p align="center">
   <strong>My CV, generated from Cue and rendered with Typst and statisk</strong>
</p>

# Usage

The resume is written in [Cue](https://cuelang.org) in `content/`. It is exported
to JSON, which [Typst](https://typst.app) turns into the PDFs and
[statisk](https://github.com/sondr3/statisk) into the website.

```sh
mise run build   # export the resume, build the PDFs and the site into _dist/
mise run dev     # the same, then serve the site and rebuild on changes
```

# License

MIT.
