# CAL-62 experimental design

CAL-62 is a human anaplastic thyroid carcinoma cell line. Cells were cultured in DMEM with 10% fetal bovine serum at 37 °C and 5% CO₂. The six RNA-seq sample IDs below correspond to the six expression columns.

| Sample IDs | Treatment | Exposure | Biological replicates |
| --- | --- | --- | ---: |
| AUF_1, AUF_2, AUF_3 | Auranofin, 1 µM | 24 h | 3 |
| C_1, C_2, C_3 | DMSO vehicle | 24 h | 3 |

The [sample sheet](sample_metadata.tsv) records the author-confirmed assignments. The dose column refers to auranofin. Zero means no auranofin in the vehicle group. Replicate numbers identify samples within each condition. The statistical model uses an unpaired comparison.

The experiment sampled one concentration at one exposure time. These measurements cannot establish a dose–response relationship, time course, viability or a mechanism of drug resistance.

Sequencing was performed by Beijing Allwegene Technology Co., Ltd. The retained assay documentation is summarized in [sequencing methods](../02_RNAseq/02_quality_control/sequencing_methods.md).
