"""Check the download and compare retained tables. Requires Python 3.8+."""
import csv
import hashlib
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RNA = ROOT / "02_RNAseq"
PROVIDER = RNA / "01_gene_quantification"
QC = RNA / "02_quality_control"
SAMPLES = ["AUF_1", "AUF_2", "AUF_3", "C_1", "C_2", "C_3"]


def check(condition, message):
    if not condition:
        raise SystemExit("FAILED: " + message)


def rows(path):
    with path.open(encoding="utf-8-sig", newline="") as handle:
        yield from csv.DictReader(handle, delimiter="\t", quoting=csv.QUOTE_NONE)


def verify_files():
    lines = (ROOT / "checksums.sha256").read_text(encoding="utf-8").splitlines()
    for line in lines:
        expected, filename = line.split("  ", 1)
        data = (ROOT / filename).read_bytes()
        check(hashlib.sha256(data).hexdigest() == expected, "checksum " + filename)
    print("Verified SHA-256 for", len(lines), "files.")


def verify_libraries():
    meta = list(rows(ROOT / "01_metadata/sample_metadata.tsv"))
    check(sorted(r["sample_id"] for r in meta) == SAMPLES, "sample IDs")
    seq = {r["Sample"]: int(r["Clean Reads"]) for r in rows(QC / "sequencing_QC.tsv")}
    mapped = next(r for r in rows(QC / "alignment_statistics.tsv")
                  if r["Sample name"] == "Total reads")
    check(seq == {s: int(mapped[s]) for s in SAMPLES}, "QC read totals")
    print("All six clean read counts agree with alignment totals.")


def compare_matrices():
    keys = set()
    for row in rows(PROVIDER / "CAL62_gene_counts.tsv"):
        key = row["geneID"]
        check(key and key not in keys, "count ID " + key)
        check(all(row[s].isdigit() for s in SAMPLES), "counts for " + key)
        keys.add(key)

    fpkm = {}
    for row in rows(PROVIDER / "CAL62_FPKM_annotated.tsv"):
        key = row["geneID"]
        check(key not in fpkm, "duplicate FPKM ID " + key)
        values = [float(row[s]) for s in SAMPLES]
        check(all(math.isfinite(v) and v >= 0 for v in values), "FPKM " + key)
        fpkm[key] = values
    check(len(keys) == 61207 and keys == fpkm.keys(), "provider ID sets")
    print("The two provider tables share 61,207 unique IDs.")

    symbols = set()
    different = 0
    filtered = []
    for row in rows(RNA / "03_analysis_input/CAL62_expression_matrix.tsv"):
        gene = row["gene_symbol"]
        check(gene and gene not in symbols, "symbol " + gene)
        symbols.add(gene)
        values = [float(row[s]) for s in SAMPLES]
        check(all(math.isfinite(v) and v >= 0 for v in values), "study matrix " + gene)
        representative = fpkm[row["ensembl_id_raw"]]
        if max(abs(x - y) for x, y in zip(values, representative)) > 1e-8:
            different += 1
            if sum(v >= 1 for v in values) >= 3:
                filtered.append(gene)
    check(len(symbols) == 60019 and different == 45, "representative IDs")
    check(sorted(filtered) == ["ARMCX5-GPRASP2", "DNAJC9-AS1", "ELFN2",
                               "POLR2J3", "POLR2J4", "RGS5", "TMSB15B"],
          "filtered representative gene list")
    print("45 of 60,019 rows differ from their representative provider row.")
    print("Seven pass the expression filter:", ", ".join(sorted(filtered)))


if __name__ == "__main__":
    verify_files()
    verify_libraries()
    compare_matrices()
    print("PASS")
