# Reproducing the CAL-62 results

## 1. Check the downloaded files

Extract the repository and run the commands below from its root. The optional integrity check uses only the Python 3 standard library.

```sh
python 04_analysis_code/check_files.py
```

The check covers file hashes, sample identifiers, nonnegative integer counts, alignment between the two provider tables, read totals and the representative-ID comparison. TSV files are UTF-8 text. Keep original line endings for byte-level verification.

## 2. Fit the model

```sh
Rscript --vanilla 04_analysis_code/reproduce_S1a.R
```

The R script requires limma. The verification environment used R 4.3.3 and limma 3.58.1. It reads the [sample assignments](../01_metadata/sample_metadata.tsv) and the [retained study matrix](../02_RNAseq/03_analysis_input/CAL62_expression_matrix.tsv). To write a separate table, append a new output path to the command.

1. Match sample IDs to the two groups. Retain nonempty gene symbols with expression at least 1 in at least three of six samples.
2. Order by decreasing six-sample mean, then by cleaned Ensembl ID. Keep one row per symbol. The retained matrix already has unique symbol labels.
3. Transform each measurement to log2(x + 1). Fit a linear model with an intercept and an AUF indicator, using DMSO as the reference. Apply empirical Bayes moderation with `trend = TRUE`.
4. Adjust P values by the Benjamini–Hochberg method over all 14,057 tested genes. Select strong responses at adjusted P < 0.05 and absolute log2 fold change ≥ 1.

## 3. Compare against Table S1a

The [reference file](../02_RNAseq/04_results/CAL62_limma_all_tested_genes.tsv) preserves the study's complete tested-gene table in its original row order. Join to Table S1a by gene symbol. The strong-response indicator in S1a follows the thresholds above.

The script checks gene symbols, representative Ensembl IDs, all six statistics, the strong-response set and its direction. It allows floating-point variation with relative tolerance 1e-7 and an additional absolute tolerance of 1e-9 for non-probability statistics. The check for P values and adjusted P values uses relative tolerance alone.

The reference run tested 14,057 genes and identified 3,141 strong responses, with 1,785 higher and 1,356 lower with AUF. The script exits with an error on a discrepancy.

The analysis script was adapted from the study workflow for portability. It does not download reference data or require the original directory structure. The validation covers the differential expression component of Table S1a. See [availability and scope](../DATA_AVAILABILITY.md) for upstream limitations.
