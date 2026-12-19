# CV – Nils Lutz

English CV in XeLaTeX: one column, two pages, built to be read correctly by
applicant tracking systems (ATS).

**[Download the latest PDF](https://github.com/nimble-123/cv/releases/latest/download/Nils_Lutz_CV.pdf)** · [all releases](https://github.com/nimble-123/cv/releases)

## Build

Locally (TeX Live with XeLaTeX):

```sh
make        # writes Nils_Lutz_CV.pdf
make clean
```

On Overleaf: set *Menu → Compiler* to **XeLaTeX**. The IBM Plex fonts are
bundled in `fonts/`, so nothing else needs installing.

## CI and releases

Every push and pull request builds the PDF in GitHub Actions and fails if it
grows past two pages. The PDF is attached to the run as an artifact.

To publish a version, tag it:

```sh
git tag v2026.12 && git push origin v2026.12
```

The workflow then creates a GitHub release with `Nils_Lutz_CV.pdf`.

## ATS notes

- Single column, so the text extracts in reading order.
- No hyphenation, small caps or icon fonts: keywords stay whole and searchable.
- The `##` before section headings is hidden from text extraction (`accsupp`).
- Dates as `MM/YYYY`; links written out as plain text.
- PDF metadata (title, author, keywords) set via `hyperref`.

Check the extracted text after changes:

```sh
pdftotext -layout Nils_Lutz_CV.pdf - | less
```

## Content rules

- Never name clients; describe them by industry (e.g. "transmission system operator").

## Licence

All rights reserved, see [LICENSE](LICENSE). Fonts: SIL Open Font License 1.1.
