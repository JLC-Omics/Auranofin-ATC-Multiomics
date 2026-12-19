#!/usr/bin/env Rscript
# From the repository root:
# Rscript --vanilla 04_analysis_code/reproduce_S1a.R [new-output.tsv]
# Start at the retained expression matrix. The earlier mapping and aggregation
# of provider gene IDs into this matrix cannot be completely reconstructed.

args <- commandArgs(trailingOnly = TRUE)
if (length(args) > 1L) stop("Supply at most one new output path.")
if (length(args) && file.exists(args[1])) stop("Refusing to overwrite ", args[1])
if (!requireNamespace("limma", quietly = TRUE)) stop("Install Bioconductor limma.")
cat(R.version.string, "| limma", as.character(packageVersion("limma")), "\n")

read_tsv <- function(path) {
    read.delim(path, check.names = FALSE, stringsAsFactors = FALSE,
               na.strings = "", encoding = "UTF-8")
}
meta <- read_tsv("01_metadata/sample_metadata.tsv")
d <- read_tsv("02_RNAseq/03_analysis_input/CAL62_expression_matrix.tsv")
ids <- c("AUF_1", "AUF_2", "AUF_3", "C_1", "C_2", "C_3")
stopifnot(nrow(meta) == 6L, setequal(meta$sample_id, ids),
          all(c("group", "treatment", "cell_line", "dose", "treatment_time",
                "replicate_type") %in% names(meta)),
          nrow(d) == 60019L, !anyDuplicated(names(d)),
          setequal(names(d), c("ensembl_id_raw", "ensembl_id_clean", "gene_symbol", ids)))

# Match by sample ID. With DMSO as the baseline, positive logFC means higher
# mean log2(expression + 1) in cells treated with 1 uM auranofin for 24 h.
meta <- meta[match(ids, meta$sample_id), ]
treated <- meta$group == "AUF"
stopifnot(identical(meta$group, rep(c("AUF", "Control"), each = 3)),
          identical(meta$treatment, ifelse(treated, "AUF", "DMSO")),
          identical(meta$dose, ifelse(treated, "1uM", "0")),
          all(meta$replicate_type == "biological"),
          all(meta$cell_line == "CAL-62"), all(meta$treatment_time == "24h"))
design <- cbind(Intercept = 1, AUF = as.numeric(treated))
rownames(design) <- ids

# Filter before transformation. Resolve any repeated symbols by highest
# six-sample mean, breaking ties by cleaned Ensembl ID.
d <- d[!is.na(d$gene_symbol) & d$gene_symbol != "", ]
x <- as.matrix(d[, ids])
stopifnot(is.numeric(x), all(is.finite(x)), all(x >= 0))
keep <- which(rowSums(x >= 1) >= 3)
idx <- keep[order(-rowMeans(x[keep, , drop = FALSE]), d$ensembl_id_clean[keep])]
idx <- idx[!duplicated(d$gene_symbol[idx])]
y <- log2(x[idx, , drop = FALSE] + 1)
rownames(y) <- d$gene_symbol[idx]

fit <- limma::eBayes(limma::lmFit(y, design), trend = TRUE)
tab <- limma::topTable(fit, coef = "AUF", number = Inf, sort.by = "none",
                       adjust.method = "BH")
res <- data.frame(gene = rownames(tab), tab,
                  ensembl_id = d$ensembl_id_clean[idx], row.names = NULL)

# Align the archived results by gene and check every statistic before export.
ref <- read_tsv("02_RNAseq/04_results/CAL62_limma_all_tested_genes.tsv")
stopifnot(identical(names(ref), names(res)), !anyDuplicated(ref$gene),
          setequal(res$gene, ref$gene), nrow(res) == 14057L)
ref <- ref[match(res$gene, ref$gene), ]
stopifnot(identical(res$ensembl_id, ref$ensembl_id))
for (field in c("logFC", "AveExpr", "t", "P.Value", "adj.P.Val", "B")) {
    expected <- ref[[field]]
    err <- abs(res[[field]] - expected)
    # Pure relative tolerance for probabilities, including very small P values.
    prob <- field %in% c("P.Value", "adj.P.Val")
    tol <- 1e-7 * abs(expected) + (if (prob) 0 else 1e-9)
    if (any(!is.finite(err)) || any(err > tol)) stop("Mismatch in ", field)
    cat(sprintf("%-10s  max absolute difference %.3g\n", field, max(err)))
}
strong <- function(z) z$adj.P.Val < 0.05 & abs(z$logFC) >= 1
hit <- strong(res)
up <- sum(hit & res$logFC > 0)
down <- sum(hit & res$logFC < 0)
stopifnot(identical(hit, strong(ref)), sum(hit) == 3141L, up == 1785L, down == 1356L)
cat(sprintf("PASS: AUF vs DMSO, %d genes tested, %d strong (%d up, %d down).\n",
            nrow(res), sum(hit), up, down))

if (length(args)) {
    out <- file(args[1], open = "wx")
    tryCatch(write.table(res, out, sep = "\t", row.names = FALSE),
             finally = close(out))
    cat("Saved", args[1], "\n")
}
