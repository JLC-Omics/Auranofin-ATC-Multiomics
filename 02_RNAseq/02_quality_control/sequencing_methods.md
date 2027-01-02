# Sequencing and quality summaries

The provider report describes paired-end Illumina sequencing of six CAL-62 libraries (150 bases per end). Its methods list STAR v2.5.2b for alignment and HTSeq v0.5.4 for gene counting. The report describes union counting and supplies expression as fragments per kilobase of transcript per million mapped fragments (FPKM). These are provider-reported details. The original run commands and reference index were not independently verified.

| Table | How to read it |
| --- | --- |
| [Sequencing QC](sequencing_QC.tsv) | One sample per row. Raw and clean read counts use individual reads. The provider overview also describes paired fragments, so those totals differ by a factor of two. |
| [Alignment statistics](alignment_statistics.tsv) | One sample per column. Total reads agree with clean read counts in all six libraries. Several cells report both count and percent. |
| [Transcript integrity](TIN_summary.tsv) | Mean, median and standard deviation of the provider's transcript integrity number (TIN). Match by sample name because the row order differs. |
| [Sample correlation](sample_correlation_R2.tsv) | The provider labels this matrix R². Its original scale has been retained. |

Provider Q30 ranges from 91.46% to 93.00%. Total alignment rates range from 96.62% to 97.19%. These figures summarize the original processing.

The RNA-seq data for all six CAL-62 samples have been deposited in the NCBI Gene Expression Omnibus (GEO) under accession number [GSE362489](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE362489). The submission includes raw sequencing reads (FASTQ files), gene-level counts and FPKM values.

The delivered reference filenames mention GRCh38 and annotation release 100. Filenames alone do not identify the exact alignment index or the annotation used in subsequent gene-symbol aggregation.
