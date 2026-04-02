# Tree Shrew Seasonal Reproduction Multi-Omics Analysis

This repository contains the downstream bioinformatics and statistical analysis scripts used in the study of transcriptomic and small RNA profiling of male reproductive tissues in tree shrews during reproductive and non-reproductive seasons.

Library construction and high-throughput sequencing were provided by the sequencing platform. All downstream bioinformatics analyses, statistical analyses, figure generation, network construction, and in silico perturbation analyses were performed by the author.

## Project overview

This project focuses on the molecular mechanisms underlying seasonal reproductive variation in male tree shrews. Testis, caput epididymis, and cauda epididymis tissues collected during the reproductive season and non-reproductive season were analyzed using RNA-seq, sRNA-seq, differential expression analysis, functional enrichment analysis, weighted gene co-expression network analysis, integrated miRNA–candidate gene–piRNA network construction, qRT-PCR statistical analysis, and in silico perturbation analysis.

The main goals of this repository are:

- to provide the analysis scripts corresponding to the methods described in the thesis
- to document the computational workflow used in the study
- to improve transparency and reproducibility of the downstream analyses
- to clearly demonstrate the independent analysis workload of the author

## Study design

The study compared male reproductive tissues between reproductive season and non-reproductive season tree shrews.

Main tissues included:

- testis
- caput epididymis
- cauda epididymis

Main analytical components included:

- RNA-seq quality control, alignment, and gene quantification
- sRNA-seq filtering and annotation
- miRNA identification and quantification
- piRNA prediction and piRNA cluster analysis
- differential expression analysis
- PCA and sample correlation analysis
- GO and KEGG enrichment analysis
- weighted gene co-expression network analysis
- integrated miRNA–candidate gene–piRNA network construction
- qRT-PCR statistical analysis
- in silico perturbation analysis of candidate genes

## Repository structure

```text
seasonal-tree-shrew-multiomics/
├─ README.md
├─ LICENSE
├─ .gitignore
├─ environment/
│  ├─ conda_env.yml
│  └─ software_versions.md
├─ metadata/
│  ├─ sample_info.csv
│  ├─ sample_groups_testis.csv
│  ├─ sample_groups_caput.csv
│  ├─ sample_groups_cauda.csv
│  └─ gene_sets/
│     ├─ apoptosis_genes.txt
│     └─ candidate_genes.txt
├─ raw_data/
│  └─ README.md
├─ reference/
│  └─ README.md
├─ results/
│  ├─ 01_rnaseq_qc/
│  ├─ 02_srnaseq_qc/
│  ├─ 03_expression_matrix/
│  ├─ 04_deg/
│  ├─ 05_enrichment/
│  ├─ 06_miRNA/
│  ├─ 07_piRNA/
│  ├─ 08_wgcna/
│  ├─ 09_integrated_network/
│  ├─ 10_qrtpcr_stats/
│  ├─ 11_virtual_perturbation/
│  └─ figures/
├─ scripts/
│  ├─ 00_prepare_metadata.R
│  ├─ 01_rnaseq_qc.sh
│  ├─ 02_rnaseq_alignment.sh
│  ├─ 03_rnaseq_counting.sh
│  ├─ 04_srnaseq_qc_filter.sh
│  ├─ 05_miRNA_identification.sh
│  ├─ 06_piRNA_prediction.sh
│  ├─ 07_pirna_cluster.sh
│  ├─ 08_deg_analysis.R
│  ├─ 09_pca_correlation_heatmap.R
│  ├─ 10_go_kegg_enrichment.R
│  ├─ 11_wgcna.R
│  ├─ 12_miRNA_gene_network.R
│  ├─ 13_piRNA_gene_overlap.sh
│  ├─ 14_integrated_network_export.R
│  ├─ 15_qrtpcr_analysis.R
│  ├─ 16_virtual_kd_GABARAPli1.R
│  ├─ 17_virtual_oe_HMGB1li75.R
│  └─ 18_plot_final_figures.R
└─ docs/
   ├─ method_to_code_mapping.md
   └─ github_release_notes.md
Data availability

The raw RNA-seq and small RNA-seq data generated in this study were deposited in NCBI Sequence Read Archive under BioProject accession:

PRJNA1396893

Processed expression matrices, differential expression results, enrichment results, novel miRNA sequences, piRNA-related files, and associated datasets were deposited in Figshare:

10.6084/m9.figshare.30993742

Due to file size limitations, raw FASTQ, BAM, and other large intermediate files are not directly included in this repository. This repository mainly provides scripts, metadata, and workflow documentation required for downstream analysis.

Software and tools

The workflow includes the following major software tools:

Cutadapt
STAR
SAMtools
featureCounts
RSeQC
Bowtie
miRDeep2
miRanda
pirAT
proTRAC
bedtools
R
DESeq2
clusterProfiler
WGCNA
GSVA
Cytoscape

Please refer to environment/software_versions.md for detailed software versions used in the thesis.

Workflow summary
1. RNA-seq preprocessing and quantification

RNA-seq raw FASTQ files were quality-controlled using Cutadapt, aligned to the tree shrew reference genome using STAR, and quantified at gene level using featureCounts. Read distribution across genomic features was summarized using RSeQC.

Corresponding scripts:

scripts/01_rnaseq_qc.sh
scripts/02_rnaseq_alignment.sh
scripts/03_rnaseq_counting.sh
2. sRNA-seq preprocessing and annotation

Small RNA reads were filtered by length and non-target RNA types. Remaining reads were used for miRNA and piRNA analyses.

Corresponding scripts:

scripts/04_srnaseq_qc_filter.sh
scripts/05_miRNA_identification.sh
scripts/06_piRNA_prediction.sh
scripts/07_pirna_cluster.sh
3. Differential expression analysis

Raw count matrices were filtered and analyzed using DESeq2. Variance stabilizing transformation was applied for unsupervised analyses such as PCA and clustering.

Corresponding scripts:

scripts/08_deg_analysis.R
scripts/09_pca_correlation_heatmap.R
4. Functional enrichment analysis

Differentially expressed genes were subjected to GO and KEGG enrichment analyses.

Corresponding script:

scripts/10_go_kegg_enrichment.R
5. Co-expression network analysis

Weighted gene co-expression network analysis was performed based on VST-normalized expression matrices to identify modules associated with reproductive state.

Corresponding script:

scripts/11_wgcna.R
6. Integrated miRNA–candidate gene–piRNA network analysis

Candidate genes were integrated with miRNA target prediction results and piRNA genomic overlap results to construct an integrated regulatory network for Cytoscape visualization.

Corresponding scripts:

scripts/12_miRNA_gene_network.R
scripts/13_piRNA_gene_overlap.sh
scripts/14_integrated_network_export.R
7. qRT-PCR statistical analysis

qRT-PCR expression data were statistically analyzed and visualized to validate selected genes.

Corresponding script:

scripts/15_qrtpcr_analysis.R
8. In silico perturbation analysis

Two candidate genes were further evaluated using computational perturbation analyses in testis samples:

GABARAPli1: virtual knockdown analysis
HMGB1li75: virtual overexpression analysis

These analyses were designed to assess whether perturbation of candidate genes could shift the local transcriptomic state toward the non-reproductive-season-like pattern and influence apoptosis-related transcriptional programs.

Corresponding scripts:

scripts/16_virtual_kd_GABARAPli1.R
scripts/17_virtual_oe_HMGB1li75.R
Script list and purpose
Script	Purpose
00_prepare_metadata.R	Prepare sample metadata
01_rnaseq_qc.sh	RNA-seq quality control
02_rnaseq_alignment.sh	RNA-seq alignment using STAR
03_rnaseq_counting.sh	Gene quantification and alignment summary
04_srnaseq_qc_filter.sh	sRNA-seq filtering and non-target RNA removal
05_miRNA_identification.sh	miRNA identification and quantification
06_piRNA_prediction.sh	piRNA prediction
07_pirna_cluster.sh	piRNA cluster analysis
08_deg_analysis.R	Differential expression analysis
09_pca_correlation_heatmap.R	PCA and sample correlation
10_go_kegg_enrichment.R	GO and KEGG enrichment
11_wgcna.R	WGCNA analysis
12_miRNA_gene_network.R	miRNA–candidate gene network
13_piRNA_gene_overlap.sh	piRNA overlap with candidate gene regions
14_integrated_network_export.R	Export integrated network tables
15_qrtpcr_analysis.R	qRT-PCR statistics and plotting
16_virtual_kd_GABARAPli1.R	In silico knockdown of GABARAPli1
17_virtual_oe_HMGB1li75.R	In silico overexpression of HMGB1li75
18_plot_final_figures.R	Final figure output
Input files

Typical inputs include:

raw RNA-seq FASTQ files
raw sRNA-seq FASTQ files
tree shrew reference genome FASTA
tree shrew annotation GTF/BED
known miRNA reference files
non-coding RNA reference files
transposable element annotation files
sample metadata files
apoptosis-related gene sets
candidate gene lists
Output files

Typical outputs include:

cleaned FASTQ files
BAM files and indices
count matrices
VST-normalized matrices
DEG result tables
PCA plots
sample correlation heatmaps
GO/KEGG enrichment tables and figures
WGCNA module assignments
integrated network edge tables
qRT-PCR statistical summaries
virtual perturbation heatmaps and ssGSEA plots
Reproducibility notes

This repository is intended to reflect the computational workflow used in the thesis as closely as possible. Depending on local software configuration and file organization, users may need to modify input/output paths before running the scripts.

Because some analyses depend on external reference files and large sequencing datasets, users should prepare the required resources before executing the full pipeline.

The virtual perturbation analyses are computational exploratory analyses based on expression matrices and local co-expression relationships. These analyses are intended to provide supportive evidence for candidate gene function and should not be interpreted as direct experimental gene knockout or overexpression results.

Notes on authorship and analysis contribution

This repository is provided to document the author's independent downstream analytical work. In this study:

sample collection and biological validation experiments were performed as part of the research project
library construction and sequencing were provided by the sequencing platform
downstream bioinformatics analyses, statistical analyses, network analyses, data visualization, and in silico perturbation analyses were performed by the author
How to use

A minimal suggested execution order is:

prepare metadata
run RNA-seq preprocessing
run sRNA-seq preprocessing
perform differential expression analysis
generate PCA and correlation plots
run enrichment analyses
perform WGCNA
construct integrated regulatory networks
analyze qRT-PCR data
run virtual perturbation analyses
generate final figures
Citation

If you use this repository, please cite the associated thesis and related dataset records.

Contact

For questions regarding this repository, please contact the repository owner.
