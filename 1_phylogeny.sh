#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --job-name=phylogeny
#SBATCH --ntasks-per-node=8
#SBATCH --time=12:30:00
#SBATCH --mail-user=mzysn15@nottingham.ac.uk
#SBATCH --output=/gpfs01/home/mzysn15/GIT/LIFE4141_2526.out
#SBATCH --error=/gpfs01/home/mzysn15/GIT/LIFE4141_2526.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=mzysn15@exmail.nottingham.ac.uk

# Script to make quick phylogeny 
# First step is to convert vcf to phylip format using python script
REF=/gpfs01/home/mzysn15/life4141/vcf/stick.100b
#Load Default Python
module load python-uoneasy/3.12.3-GCCcore-13.3.0
python /gpfs01/home/mzysn15/life4141/vcf2phylip.py -i $REF.vcf.gz -o $REF.phy

# Use raxml to make bootstrapped phylogeny
module load raxml-ng-uoneasy/1.2.0-GCC-12.3.0
# This may take some time to run even with small datasets
# GTR is model of evolution assumed
raxml-ng --all --msa $REF.min4.phy --threads 8 --model GTR --prefix $REF --bs-trees 100 
# many softwares available to visualise tree, output is Newick Standard Format

