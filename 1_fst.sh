#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --job-name=fst.scan
#SBATCH --ntasks-per-node=1
#SBATCH --mem=1G
#SBATCH --time=03:00:00
#SBATCH --mail-user=mzysn15@nottingham.ac.uk
#SBATCH --output=/gpfs01/home/mzysn15/GIT/LIFE4141_2526.out
#SBATCH --error=/gpfs01/home/mzysn15/GIT/LIFE4141_2526.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=mzysn15@exmail.nottingham.ac.uk

module load vcftools-uoneasy/0.1.16-GCC-12.3.0

# Use this command to extract individual names (which will include path)
module load bcftools-uoneasy/1.18-GCC-13.2.0
bcftools query -l /gpfs01/home/mzysn15/life4141/vcf/stick.100b.vcf.gz
# Basic script to estimate Fst in windows across the genome
# Example code for vcftools Fst window scan in obse vs obsm contrast

vcftools --gzvcf ~/life4141/vcf/stick.100b.vcf.gz \
--max-missing 0.8 \
--maf 0.05 \
--weir-fst-pop obse.txt \
--weir-fst-pop obsm.txt \
--fst-window-size 5000 \
--fst-window-step 5000

# Best practice to keep only sites with less than 20% of the data missing
# MAF as before - both MAF and missing should have no impact because already filtered on this basis
# A suggested window size; you may experiment to see if you can reduce this to the point that adjacent outlier (top 1%) windows start to get similar values.
# Means windows will not overlap with the above window-size. Change in concert with that value.

# Plain text files required for the above according to vcftools manual, list of the membership of each population:
