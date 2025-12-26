#!/bin/bash

# Number of CPU cores to use
CPUS=4

# Reference genome
REF="Ecoli_Ref.fasta"

# List of sample names
SAMPLES=(S1 S2 S3 S4 S5 S6 S7 S8 S9 S10)

# Loop through samples
for SAMPLE in "${SAMPLES[@]}"; do
    echo "Running Snippy for $SAMPLE"

    snippy \
        --cpus $CPUS \
        --outdir "$SAMPLE" \
        --ref "$REF" \
        --R1 "${SAMPLE}_R1.fastq.gz" \
        --R2 "${SAMPLE}_R2.fastq.gz" \
        --force
done
