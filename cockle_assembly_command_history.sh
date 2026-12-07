# Cockle genome comparison
#project folder
cd ~/cockle_qc

#check the current directory
pwd

#list
ls

#prepared_assemblies
ls prepared_assemblies

#Check gzip file for integrity
gzip -t prepared_assemblies/Cedule_V12_primary.fna.gz

#check conda environment
conda info --envs

#Activate SeqKit environment
conda activate cockle_seqkit

#seqkit version
seqkit version

#calculate the statistics
seqkit stats prepared_assemblies/Cedule_V12_primary.fna.gz

# Check raw download files
ls -lh ~/cockle_qc/raw_downloads/

# Check V1.2 downloaded files
ls -lh ~/cockle_qc/raw_downloads/Cedule_V12/

# Calculate statistics for original V1.2 FASTA
seqkit stats ~/cockle_qc/raw_downloads/Cedule_V12/GCA_947846245.1_V1.2_genomic.fna.gz

# Read the V1.2 assembly report
cat ~/cockle_qc/raw_downloads/Cedule_V12/GCA_947846245.1_V1.2_assembly_report.txt


# Calculate detailed statistics, counting N and n as gaps
seqkit stats -a -G Nn ~/cockle_qc/prepared_assemblies/Cedule_V12_primary.fna.gz

# Inspect downloaded Sanger files
ls -lh ~/cockle_qc/raw_downloads/Cedule_Sanger/

# Inspect the Sanger assembly report
grep -v '^#' ~/cockle_qc/raw_downloads/Cedule_Sanger/GCA_963989375.1_xbCerEdul1.1_assembly_report.txt | head -25