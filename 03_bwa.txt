ref_dir=
input_dir=
REFERENCE=$ref_dir/Anajas_masked_genome.fa
SAMPLE=$1


# Run bwa for mapping
# IMPORTANT: Refrence genome needs to be indexed with bwa index beforehand!
bwa mem -t 8 -M $REFERENCE -R "@RG\tID:$1\tSM:$1\tPL:ILLUMINA" \
 $input_dir/${SAMPLE}_1_val_1.fq.gz \
 $input_dir/${SAMPLE}_2_val_2.fq.gz > ./mapped_files/${SAMPLE}.sam

samtools flagstat ./mapped_files/${SAMPLE}.sam > ./mapped_files/${SAMPLE}.sam.flagstat &
samtools view -b -f 3 ./mapped_files/${SAMPLE}.sam > ./mapped_files/${SAMPLE}.pairs.bam
samtools flagstat ./mapped_files/${SAMPLE}.pairs.bam > ./mapped_files/${SAMPLE}.pairs.bam.flagstat


## Mark duplicates in the BAM files to eliminate them later during SNP calling.
samtools sort --threads 4 -n -o ./mapped_files/${1}.pairs.bam ./mapped_files/${1}.sorted.bam
samtools fixmate --threads 4 -m ./mapped_files/${1}.pairs.bam ./mapped_files/${1}.fixmate.bam
samtools sort --threads 4 -o ./mapped_files/${1}.fixmate.sorted.bam ./mapped_files/${1}.fixmate.bam
samtools markdup --threads 4 -s ./mapped_files/${1}.fixmate.sorted.bam ./mapped_files/${1}.dedup.bam
samtools index --threads 4 ./mapped_files/${1}.dedup.bam

# Remove intermediary files.
#rm ./mapped_files/${1}.fixmate.bam ./mapped_files/${1}.pairs.bam ./mapped_files/${1}.fixmate.sorted.bam ./mapped_files/${1}.sorted.bam ./mapped_files/${1}.sorted.bam.bai