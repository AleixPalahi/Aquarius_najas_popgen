#### SNP Calling - Whole dataset ####

# Max 20% missing data. (479 inds in total, so 383.2, I will make it 384)

#angsd -bam ./filelists/all_samples_with_extra_bamfiles.txt -out all_samples_with_extra_chr${CHR} -r chr_${CHR}: -P 10 \
# -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -minQ 30 -minMapQ 30 \
# -SNP_pval 1e-6 -minMaf 0.01 -setMinDepthInd 4 -minInd 384 \
# -GL 1 -doGlf 2 -doMaf 1 -doMajorMinor 1 \
# -doCounts 1 -doGeno 8 -doPost 1 -doBcf 1 -geno_minDepth 4 -postCutoff 0.95


#### SNP Calling - Regional ####
# Biggest chromosome on the biggest population (ES_PT, ca. 250 inds), with 10 cores and threads, took 2 hours and 43 minutes.
# minInd should be set to 80% of the number of individuals per population, for a max. 20% missing data. For ES_PT, minInd 194, for FR it is 100, for AT is 34
angsd -bam ./filelists/${COUNTRY}_with_extra_bamfiles.txt -out ${COUNTRY}_chr${CHR} -r chr_${CHR}: -P 10 \
 -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -minQ 30 -minMapQ 30 \
 -SNP_pval 1e-6 -minMaf 0.01 -setMinDepthInd 4 -minInd 39 \
 -GL 1 -doGlf 2 -doMaf 1 -doMajorMinor 1 \
 -doCounts 1 -doGeno 8 -doPost 1 -doBcf 1 -geno_minDepth 4 -postCutoff 0.95

#angsd -bam ./filelists/${COUNTRY}_bamfiles.txt -out ${COUNTRY}_alone -P 10 \
# -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -minQ 30 -minMapQ 30 \
# -SNP_pval 1e-6 -minMaf 0.01 -setMinDepthInd 4 -minInd 20 \
# -GL 1 -doGlf 2 -doMaf 1 -doMajorMinor 1 \
# -doCounts 1 -doGeno 8 -doPost 1 -doBcf 1 -geno_minDepth 4 -postCutoff 0.95

#### SFS ####

# Here the tolerance for missing data is smaller, just 10%. For the most part, that means minInd is 18, but for PT01 it is 9, and for ES01, ES01 and FR01 is 22, for ES13 is 24.
# For AT01, minInd 16, At02 7, AT03 9, AT04 9, PT01 10.
# I also remove the flags SNP_pval and minMaf since I do not use the doMaf flag.

# This takes ca. 1 hour for the entire genome of a population of our size (ca. 20 individuals).
#angsd -bam ./filelists/${POPULATION}_extra_samples.txt -out ${POPULATION} -P 10 \
# -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -minQ 30 -minMapQ 30 \
# -setMinDepthInd 4 -minInd 4 \
# -GL 1 -doSaf 1 -anc ${GENOME_PATH}



#### Heterozygosity ####

# Here I do the same as for the SFS but for single samples, so that the SFS has only two categories.

# This takes ca. 1 hour for the entire genome of a population of our size (ca. 20 individuals).
#angsd -bam ./filelists/${POPULATION}_bamfiles.txt -out ${POPULATION} -P 10 \
# -uniqueOnly 1 -remove_bads 1 -only_proper_pairs 1 -minQ 30 -minMapQ 30 \
# -setMinDepthInd 4 -minInd 1 \
# -GL 1 -doSaf 1 -anc ${GENOME_PATH}