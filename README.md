# CalibrationConcordance

## Research materials for Bayesian calibration concordance of space-based X-ray instruments.

Submitted to Royal Astronomical Society Techniques and Instruments (RASTI)

### Software: R, Stan

### Objective: Implementing Bayesian hierarchical model to small-sample data

Includes: model implementations, observational inputs, model diagnostics, figures, manuscript drafts, presentations, and supporting literature.

### Repository layout

| Folder | Description |
| --- | --- |
| [ConcDiscussion](ConcDiscussion/) | other items |
| [Concordance](Concordance/) | code directory |
| [Overleaf](Overleaf/) | manuscript directory |
| [2611.18241v1.pdf] | ArXiv article |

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
