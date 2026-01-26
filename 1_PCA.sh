#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --job-name=pcaprep
#SBATCH --mem=5g
#SBATCH --time=00:30:00
#SBATCH --mail-user=mzysn15@nottingham.ac.uk
#SBATCH --output=/gpfs01/home/mzysn15/GIT/LIFE4141_2526.out
#SBATCH --error=/gpfs01/home/mzysn15/GIT/LIFE4141_2526.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=mzysn15@exmail.nottingham.ac.uk

module load plink-uoneasy/2.00a3.7-foss-2023a

# Assumption of PCA is that data is independent
# Not the case for genomic data
# First step is to prune variants that are in linkage
# This will make series of new files so best to make a new directory and run witin that

mkdir -p plink
cd plink

# Set vcf to use - start with the most filtered, smallest file

VCF=/gpfs01/home/mzysn15/life4141/vcf/stick.100b.vcf.gz

# Perform linkage pruning - i.e. identify prune sites
# Like many softwares plink was developed for use on human genomes, so we have to edit the expectation
# --double-id duplicates the ID of samples, plink typically expects pedigree data, not necessary for us
# --allow-extra-chr plink expects human chromosomes!
# --set-missing-var-ids - so plink does not look for annotated ID names for SNPs
# --indep-pairwise set a window of 50kb and 10 bp window, set r-squared threshold - prune any that show a threshold greater than 0.1

# Identify sites to prune 
plink --vcf "$VCF" --double-id --allow-extra-chr \
--set-missing-var-ids @:# \
--indep-pairwise 50 10 0.1 --out stick
# Prune and creat PCA
# --extract only use those positions for pca
plink --vcf "$VCF" --double-id --allow-extra-chr --set-missing-var-ids @:# \
--extract stick.prune.in \
--make-bed --pca --out stick
