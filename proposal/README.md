# Proposal

- `Ascent Networks Proposal - Bay Queue Display Software.pdf` is the proposal as delivered on 1 Dec 2026. Its cover page is the original vector page from the template.
- `Ascent Networks Proposal - Bay Queue Display Software (rebuilt).pdf` is the same content regenerated from `src/` on 7 Dec 2026 to prove the source works. Its cover page is an image, so the cover text cannot be selected. Everything else matches.
- `src/proposal.html` is the source. `src/logo.png`, `src/sign.png` and `src/cover.png` were cropped from the template PDF in `reference/`.

## Rebuild

Needs Google Chrome and internet access (the Poppins font loads from Google Fonts).

macOS or Linux:

```bash
./src/build.sh
```

Windows PowerShell, from the `proposal\src` folder:

```powershell
& "C:\Program Files\Google\Chrome\Application\chrome.exe" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=15000 --print-to-pdf="$PWD\..\proposal-rebuilt.pdf" "file:///$($PWD.Path -replace '\\','/')/proposal.html"
```

## Editing

- Each `<div class="page">` is one fixed page. Page breaks are manual, so after changing text, rebuild and check that nothing runs past the footer line. Move content between pages by hand if it does.
- Page numbers in the footers and the `counter-reset` values on the Terms lists are typed by hand. Update them if clauses move between pages.
- Amounts are in the table on page 5, the maintenance fee on page 6, the date on page 8.
- The proposal is out of date against the current scope. See section 6 of `docs/HANDOFF.md`.
