#!/bin/bash
# Script for mpileup in bcftools to generate VCF / BCF file
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=20
#SBATCH --job-name=stickpileupMQ20
#SBATCH --mem=20g
#SBATCH --time=00:30:00
#SBATCH --mail-user=mzysn15@nottingham.ac.uk
#SBATCH --output=/gpfs01/home/mzysn15/GIT/LIFE4141_2526.out
#SBATCH --error=/gpfs01/home/mzysn15/GIT/LIFE4141_2526.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=mzysn15@exmail.nottingham.ac.uk
module load bcftools-uoneasy/1.18-GCC-13.2.0

# Concatenate all vcf files into a single vcf file
bcftools concat --file-list /gpfs01/home/mzysn15/life4141/vcf.list.txt -Oz --output /gpfs01/home/mzysn15/life4141/vcf/stick.vcf.gz
bcftools index /gpfs01/home/mzysn15/life4141/vcf/stick.vcf.gz
