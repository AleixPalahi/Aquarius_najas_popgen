POP=Spain
MAX_K=8
REPS=10
input_dir=


# Run NGSadmix.
for K in $(seq 1 ${MAX_K}); do
  for REP in $(seq 1 ${REPS}); do

    # Unique seed for reproducibility
    SEED=$((1000*K + REP))

    # Output prefix (creates e.g. AT_K3_rep7.Q)
    OUT="${POP}_thinned_100_K${K}_rep${REP}"

    echo "Running K=${K}, rep=${REP}, seed=${SEED}"

    NGSadmix -likes $input_dir/${POP}_all_samples_whole_genome_thinned_100.beagle.gz \
     -K ${K} -P 10 -o "${OUT}" -minMaf 0.05 -minInd 202 \
     -seed ${SEED}

  done
done