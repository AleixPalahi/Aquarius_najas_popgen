# Create a variable for the threshold of minimum samples in the PHYLIP file.
SAMPLES=$1


# Run IQTREE
iqtree2 -nt 4 -bnni -s merged_with_paludum_all_samples.min${SAMPLES}.phy \
 -st DNA -m MFP \
 -alrt 1000 -B 10000 \
 --prefix merged_with_paludum_all_samples_${SAMPLES}