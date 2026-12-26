# CalibrationConcordance

Research materials for Bayesian calibration concordance of space-based X-ray instruments.
Submitted to Royal Astronomical Society Techniques and Instruments (RASTI)

Software: R, Stan
Objective: Implementing Bayesian hierarchical model to small-sample data
Includes: model implementations, observational inputs, model diagnostics, figures, manuscript drafts, presentations, and supporting literature.

## Repository layout

| Folder | Description |
| --- | --- |
| [ConcDiscussion](ConcDiscussion/) | other items |
| [Concordance](Concordance/) | code directory |
| [Overleaf](Overleaf/) | manuscript directory |
| [Overleaf](Overleaf/) | ArXiv article |

```text
CalibrationConcordance/
├── Concordance/
│   ├── concordance.Rproj   # RStudio project
│   ├── realData/           # Bandpass data, uncertainties, tau matrices and correlations
│   ├── simulations/        # Model 1, Model 2 and Model 3 R Markdown/Stan files
│   ├── rmd_analysis/       # Diagnostics and model-comparison notebooks
│   ├── rmd_plot/           # Parameter plots, residuals, WAIC and predictive checks
│   ├── output/             # Existing CSV and LaTeX result tables
│   └── plots/              # Existing PDF figures
├── ConcDiscussion/
│   ├── Drafts/             # Manuscript versions, LaTeX resources and figures
│   ├── Poster/             # Poster source, assets and PDF
│   ├── Presentation/       # Presentation PDFs, Keynote file and assets
│   ├── Papers/             # Background papers
│   ├── References/         # Reference literature
│   ├── Extra/              # Additional literature
│   ├── ReadMe.txt          # Historical notes on models and output naming
│   ├── old_draft.tex       # Earlier manuscript source
│   └── My_env.pages        # Apple Pages document
└── Overleaf/            # Manuscript sources, bibliography, styles and Plots/
```

## Working with the analysis

Open `Concordance/concordance.Rproj` in RStudio. The notebooks use R and `rstan`, with packages including `Matrix`, `reshape2`, `ggplot2`, `dplyr`, `tidyr`, `gridExtra`, `abind`, and `nlme`. R Markdown rendering also requires `knitr` and `rmarkdown`; compiling Stan models requires an appropriate C++ toolchain.

The source notebooks retain their original local path settings, including `main_loc <- '~/Concordance'`. Before running a notebook, update `main_loc` and any other local path variables to the location of the `Concordance` folder in your checkout. Opening the RStudio project alone does not replace these explicit paths.

Suggested navigation:

1. Inspect `realData/` and the preprocessing chunks in `simulations/Model_1.Rmd`, `Model_2.Rmd`, or `Model_3.Rmd`.
2. Review model settings, selected variants, sampling parameters and output paths before fitting.
3. Use the model notebooks and associated `.stan` files to generate posterior fits.
4. Run the analysis and plotting notebooks against the corresponding fit files, or inspect the included tables and figures directly.

### Reproducibility notes

- This repository preserves a research working snapshot, not a tested one-command pipeline. No simulations were rerun during upload, and package versions are not pinned.
- Several notebooks write or read posterior samples named `Sim_model_*.rds`. Those files are not present in this snapshot and must be generated or supplied separately. The included `Stan_model_*.rds` files are not substitutes for the missing posterior fits; rebuild compiled Stan objects if they are incompatible with your environment.
- `ConcDiscussion/ReadMe.txt` contains historical file names and references to other locations. Not every file it mentions is included here.
- Drafts and presentation files are retained as supplied. Some nested documentation describes templates rather than the overall research project.

## Manuscripts and presentations

`Overleaf/` contains the separately supplied manuscript snapshot, including `main.tex`, `aas_paper.tex`, `draft_forsubmission.tex`, the dated submission source, `references.bib`, AASTeX/RASTI class and bibliography styles, and `Plots/`. These files are preserved as supplied; no manuscript compilation was performed during upload.

The manuscript folders contain LaTeX sources, bibliographies, class/style files and figures. Compile from the relevant draft directory so relative references can resolve. Poster sources and assets are under `ConcDiscussion/Poster/`; existing PDF outputs can be read without building the sources. `.pages` and `.key` files require compatible Apple applications or export tools.

## Included files and exclusions

Research data, code, saved `.rds` files, figures, documents and literature in the three source folders are retained. Local RStudio caches (`.Rproj.user`), R session/history files (`.RData`, `.RDataTmp`, `.Rhistory`), and macOS metadata (`.DS_Store`, AppleDouble files and Finder icon files) are excluded. In particular, multi-gigabyte temporary session files are not part of the repository.

## Rights

No license is granted by this README. Included third-party publications and template resources retain their respective copyright and license terms.
