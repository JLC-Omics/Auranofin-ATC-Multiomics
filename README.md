# Auranofin response in CAL-62 cells

This repository contains the **CAL-62 bulk RNA-seq** data and analysis code for *Integrative omics reveals conserved stress-response programs in auranofin-treated anaplastic thyroid carcinoma*. It covers the CAL-62 differential expression analysis in Table S1a. Metabolomics, public cohorts and cross-model prioritization are outside this version.

We sequenced six libraries from two groups of CAL-62 cells. Three biological replicates received 1 µM auranofin (AUF) for 24 hours and three received DMSO vehicle for the same duration. The analysis compares two independent groups. Positive log2 fold changes indicate higher expression with AUF.

## Choose a starting point

| Goal | Files |
| --- | --- |
| Analyze gene counts independently | [Counts](02_RNAseq/01_gene_quantification/CAL62_gene_counts.tsv) and [six-sample design](01_metadata/sample_metadata.tsv) |
| Examine normalized expression and annotations | [Provider FPKM and annotation](02_RNAseq/01_gene_quantification/CAL62_FPKM_annotated.tsv) |
| Reproduce Table S1a | [Study expression matrix](02_RNAseq/03_analysis_input/CAL62_expression_matrix.tsv), [R script](04_analysis_code/reproduce_S1a.R) and [reference statistics](02_RNAseq/04_results/CAL62_limma_all_tested_genes.tsv) |
| Check library quality | [Sequencing and alignment summaries](02_RNAseq/02_quality_control/) and [experimental design](01_metadata/experimental_design.md) |

**Join the provider tables by `geneID`.** Their row order differs. The files contain 61,207 unique identifiers each. The study matrix has 60,019 rows after historical processing. See [how these tables relate](02_RNAseq/03_analysis_input/preprocessing_notes.md).

## Reproduce the differential expression analysis

Download the full repository, extract it and open a terminal at its root. Use R with the Bioconductor package [limma](https://bioconductor.org/packages/limma/). The verification run used R 4.3.3 and limma 3.58.1. The optional integrity check requires Python 3.8 or later.

```sh
Rscript --vanilla 04_analysis_code/reproduce_S1a.R
```

This command fits the model again and compares all six numeric results per gene with the archived table. It reads only local files. Supply a new filename as the last argument to export a recomputed table. The script refuses to overwrite an existing file.

| Tested genes | Strong responses | Higher with AUF | Lower with AUF |
| ---: | ---: | ---: | ---: |
| 14,057 | 3,141 | 1,785 | 1,356 |

Strong response requires a Benjamini–Hochberg adjusted P value below 0.05 and an absolute log2 fold change of at least 1. [Analysis and verification details](05_documentation/reproducibility.md)

## Availability and limits

The RNA-seq data for all six CAL-62 samples have been deposited in the NCBI Gene Expression Omnibus (GEO) under accession number [GSE362489](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE362489). The submission includes raw sequencing reads (FASTQ files), gene-level counts and FPKM values.

The [processed CAL-62 expression matrix](02_RNAseq/03_analysis_input/CAL62_expression_matrix.tsv) and the [R code](04_analysis_code/reproduce_S1a.R) used to reproduce the differential expression results in Table S1a are publicly available in this repository.

No read alignments were located in the retained delivery. The complete historical gene mapping and aggregation procedure could not be recovered.

[Data availability](DATA_AVAILABILITY.md) · [Column definitions](05_documentation/data_dictionary.tsv) · [File origins](05_documentation/file_manifest.tsv) · [SHA-256 checksums](checksums.sha256)
