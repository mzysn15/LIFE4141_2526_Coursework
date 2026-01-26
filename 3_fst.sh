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

cd /gpfs01/home/mzysn15/life4141/

module load bcftools-uoneasy/1.18-GCC-13.2.0
module load vcftools-uoneasy/0.1.16-GCC-12.3.0

# Create obse.txt with all Obse samples
bcftools query -l /gpfs01/home/mzysn15/life4141/vcf/stick.100b.vcf.gz | grep "Obse" > obse.txt

# Create obsm.txt with all Obsm samples
bcftools query -l /gpfs01/home/mzysn15/life4141/vcf/stick.100b.vcf.gz | grep "Obsm" > obsm.txt

YOURVCF=/gpfs01/home/mzysn15/life4141/vcf/stick.100b.vcf.gz

# Run Fst analysis
vcftools --gzvcf $YOURVCF \
--max-missing 0.8 \
--maf 0.05 \
--weir-fst-pop obse.txt \
--weir-fst-pop obsm.txt \
--fst-window-size 1000 \
--fst-window-step 1000 \
--out fst_results_OvsO/1kb
