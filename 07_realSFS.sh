POP1=$1
POP2=$2
SAF_DIR=


##### FST estimation #####

# For calculating Fst, we need to reconstruct the 2D-SFS between all pairs of populations within the same region/cluster.

# Obtain an estimate of the SFS through multiple iterations until Maximum Likelihood does not improve anymore, then calculate Fst and output it.
# The Weighted Fst is found in the last line of the SLURM output.
# This can take several hours per pair of populations (using the default 4 threads = 4 cores) after the .saf.idx files are obtained with ANGSD. Setting at 24 hours to play it safe.
# We use the fold 1 option since we do not know the ancestral state, hence we need the folded SFS.

realSFS -fold 1 -maxiter 1000 -tole 1e-7 $SAF_DIR/${POP1}.saf.idx $SAF_DIR/${POP2}.saf.idx > ${POP1}_${POP2}.ml

# By choosing --whichFst 1, we calculate Hudson's Fst. This usually gives lower values than WC, but it is the same that Clam uses, so better to use this and make it consistent.
realSFS fst index -fold 1 -whichFst 1 \
 $SAF_DIR/${POP1}.saf.idx $SAF_DIR/${POP2}.saf.idx \
 -sfs ${POP1}_${POP2}.ml -fstout ${POP1}_${POP2}_hudson

realSFS fst stats ${POP1}_${POP2}_hudson.fst.idx



##### Theta (and pi) estimation #####

# For calculating theta, we need to reconstruct this time the 1D-SFS for each population.
# This runs within minutes, might be worth giving one hour to be safe.

realSFS -P 2 -fold 1 -maxiter 1000 -tole 1e-10 $SAF_DIR/${POP1}.saf.idx > ${POP1}.sfs

realSFS saf2theta $SAF_DIR/${POP1}.saf.idx -sfs ${POP1}.sfs -fold 1 -outname ${POP1}

thetaStat do_stat ${POP1}.thetas.idx

# After finishing, the script "realSFS_calculate_pi.sh" can be used to obtain the genome-wide estimate of pi.