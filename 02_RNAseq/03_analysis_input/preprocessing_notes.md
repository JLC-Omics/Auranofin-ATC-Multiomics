# From gene measurements to the analysis matrix

## Provider-level measurements

[Counts](../01_gene_quantification/CAL62_gene_counts.tsv) and [FPKM](../01_gene_quantification/CAL62_FPKM_annotated.tsv) have the same 61,207 unique IDs, including 583 provider-defined Novel IDs. Keep identifiers as strings. Join by `geneID` and match sample columns by name. The tables have different row orders and a gene symbol may label more than one provider ID.

## Historical processing

The [retained analysis matrix](CAL62_expression_matrix.tsv) contains one row per gene-symbol label (60,019 rows). Project records document Ensembl ID processing, gene-symbol mapping and aggregation. The precise annotation snapshot, full membership of each group and original aggregation script are incomplete. The two ID fields identify representatives. They do not enumerate all contributing IDs.

For an audit, match each representative `ensembl_id_raw` to `geneID` in the provider FPKM table and compare all six values. With an absolute tolerance of 1e-8, 45 rows differ in at least one sample. Seven of these pass the study expression filter. They are ARMCX5-GPRASP2, DNAJC9-AS1, ELFN2, POLR2J3, POLR2J4, RGS5 and TMSB15B. Only ELFN2 meets the study's strong-response criterion. This pattern is consistent with historical aggregation but does not identify a unique transformation.

## Reproducible starting point

The R analysis starts from the retained normalized matrix before log transformation. It uses the six expression columns, filters on the original scale and fits the model on log2(x + 1). The duplicate-symbol rule in the R script operates downstream of the historical mapping step. It cannot reconstruct that earlier step.

For an independent count-based analysis, start from the full provider counts and document your own filtering, normalization and model. Such an analysis may give different results.
