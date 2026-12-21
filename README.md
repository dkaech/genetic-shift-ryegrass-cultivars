This repository contains the code used in the following study:

**Genetic diversity of perennial ryegrass under different managements**

Damian Käch, Beat Reidy, Bruno Studer, Roland Kölliker

Preprint 2026, doi: [PREPRINT DOI]

Data: Zenodo, doi: [10.5281/zenodo.25485923](https://doi.org/10.5281/zenodo.25485923)

Raw sequencing reads: NCBI SRA, BioProject [PRJNAxxxxxx]


## 🧪 Overview
Six perennial ryegrass (*Lolium perenne* L.) cultivars and three two-cultivar mixtures were grown in a field experiment at two locations under regular cutting, cow grazing, and simulated grazing, and sampled in 2020, 2022, and 2023. A greenhouse experiment (2025) served as reference for the sown cultivars. Pooled samples were genotyped using ddRAD sequencing, and genetic differentiation and composition were analysed using *F*<sub>ST</sub>, PERMANOVA, DAPC, PCA, and ADMIXTURE.


## 📁 Repository Structure
```
├── 01_Data/        # download from Zenodo (not tracked)
├── 02_Results/     # intermediate R objects and figures
└── 03_Scripts/     # Quarto/R scripts
```


## 📜 Scripts Overview
`00_CuCo.qmd` is the main document: it sources `01_Init.R` and includes all other scripts in order. `00_CuCo.html` is the rendered report.

- `01_Init.R`: Load packages and define shared functions.
- `02_varcall.qmd`: Demultiplexing, adapter trimming, mapping, and variant calling (run on a computing cluster).
- `03_data_prep.qmd`: Filter allele counts and build pooldata objects.
- `04_fst.qmd`: Pairwise *F*<sub>ST</sub>.
- `05_permanova.qmd`: PERMANOVA for the split-plot design.
- `06_dapc.qmd`: DAPC.
- `07_admixture.qmd`: ADMIXTURE and share of cultivars in mixtures.
- `08_pca.qmd`: PCA.
- `09_combined.qmd`: Combined figures.


## ▶️ Reproducing the Analysis
1. Download the data from Zenodo and place the folder as `01_Data/`.
2. Run the chunks set to `eval: false` in `03_data_prep.qmd` once to generate the pooldata objects (not tracked because of file size).
3. Render `03_Scripts/00_CuCo.qmd` with Quarto.


## 📄 License
Code is released under the MIT License (see `LICENSE`).
