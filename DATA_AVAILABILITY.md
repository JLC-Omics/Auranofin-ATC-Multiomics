# Data availability and scope

## Material retained

This collection includes the six-sample gene counts, FPKM values and annotations provided by the sequencing service, sample metadata, provider quality summaries, the normalized expression matrix used for the study, the reference differential expression table and a reproducible R analysis.

The counts and FPKM values are **processed gene-level data**. Counts allow an independent downstream analysis. The study-specific matrix is the input for reproducing Table S1a.

## GEO submission and remaining limitations

The RNA-seq data for all six CAL-62 samples have been deposited in the NCBI Gene Expression Omnibus (GEO) under accession number [GSE362489](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE362489). The submission includes raw sequencing reads (FASTQ files), gene-level counts and FPKM values.

The retained delivery contains no SAM, BAM or CRAM files.

The original annotation snapshot, the complete many-to-one mapping and the script used to aggregate the provider values could not be recovered in full. [Preprocessing notes](02_RNAseq/03_analysis_input/preprocessing_notes.md) describe the observed differences and the start of the reproducible analysis.

## Coverage

This repository covers CAL-62 RNA-seq. It makes no claim of a public archival DOI or repository-policy exemption. It contains no patient-level data or external cohort downloads. For provenance and integrity, see the [manifest](05_documentation/file_manifest.tsv) and [checksums](checksums.sha256).
