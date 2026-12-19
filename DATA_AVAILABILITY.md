# Data availability and scope

## Material retained

This collection includes the six-sample gene counts, FPKM values and annotations provided by the sequencing service, sample metadata, provider quality summaries, the normalized expression matrix used for the study, the reference differential expression table and a reproducible R analysis.

The counts and FPKM values are **processed gene-level data**. Counts allow an independent downstream analysis. The study-specific matrix is the input for reproducing Table S1a.

## Missing material

The data retention period expired and the sequencing service provider ceased operations. The original FASTQ files for all six libraries are no longer available. The retained delivery contains no SAM, BAM or CRAM files. The provider's summary metrics cannot be independently recomputed from the reads. Remapping and read-level quantification are also unavailable.

The original annotation snapshot, the complete many-to-one mapping and the script used to aggregate the provider values could not be recovered in full. [Preprocessing notes](02_RNAseq/03_analysis_input/preprocessing_notes.md) describe the observed differences and the start of the reproducible analysis.

## Coverage

This repository covers CAL-62 RNA-seq. It makes no claim of a GEO or SRA accession, public archival DOI or repository-policy exemption. It contains no patient-level data or external cohort downloads. For provenance and integrity, see the [manifest](05_documentation/file_manifest.tsv) and [checksums](checksums.sha256).
