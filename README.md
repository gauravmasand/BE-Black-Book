# BE Final-Year Project — BlackBook

**Project Title:** Molecular Property Prediction with Graph Neural Networks
**Department:** Artificial Intelligence and Data Science
**Institute:** Dr. D.Y. Patil Institute of Technology, Pimpri, Pune
**University:** Savitribai Phule Pune University (SPPU)
**Academic Year:** 2025-2026

## Authors

| Student | Exam Seat No. |
|---|---|
| Atharv Patil | B400241051 |
| Gaurav Masand | B400241025 |
| Sayali Chavan | B400240943 |
| Yash Shinkar | B400241089 |

**Internal Guide:** Prof. Dr. Vanita Kshirsagar (Assistant Professor)
**HOD:** Dr. Shubhangi Vairagar
**Principal:** Dr. Nitin Sherje

## Repository contents

| File | Description |
|---|---|
| `BE_Project_BlackBook_Final.tex` | Production LaTeX source for the BlackBook |
| `BE_Project_BlackBook_Final.pdf` | Compiled BlackBook (78 pages, A4) |
| `BE_PROJECT_REPORT_FORMAT_TERM_II_LATEX_FILE_DY.tex` | Original SPPU/DIT institutional template (kept for reference) |
| `DPU_DYP_Logo.png`, `dpu_logo.jpg` | Institute logos |
| `fig_*.png` | All figures embedded in the BlackBook (architecture, training curve, parity plot, dataset distribution, sample molecules, etc.) |

## Build instructions

The document uses standard `pdflatex` and TikZ. To rebuild the PDF:

```bash
pdflatex -interaction=nonstopmode BE_Project_BlackBook_Final.tex
pdflatex -interaction=nonstopmode BE_Project_BlackBook_Final.tex   # second pass for TOC / cross-refs
```

Required packages: `tikz`, `tabularx`, `geometry`, `tocbibind`, `appendix`, `titletoc`, `titlesec`, `float`, `subcaption`, `multirow`, `graphicx`, `fancyhdr`, `xcolor`, `booktabs`, `everypage`, `amsmath`, `amssymb`, `listings`, `caption`, `hyperref`.

## Project at a glance

- **Task:** Predict pIC₅₀ potency on the human hepatocellular carcinoma (HepG2) cell line.
- **Data:** 15,960 curated ChEMBL bioactivity records → 14,719 valid molecular graphs.
- **Model:** Two-layer Graph Convolutional Network (6 → 64 → 64) with ReLU, dropout 0.5, global mean pooling and a linear regression head.
- **Training:** Adam optimizer, lr = 1×10⁻³, batch = 32, 10 epochs, MSE loss.
- **Results:** Test MSE = 0.0950, Test RMSE = 0.0974, Validation MSE = 0.0931, Validation RMSE = 0.0950.
