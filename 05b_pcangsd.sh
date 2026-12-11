input_dir=


# Run PCAngsd. (this takes ca 40 mins in 10 cores).
pcangsd \
 --beagle $input_dir/Austria_all_samples_whole_genome_thinned_100.beagle.gz \
 -e 10 \
 --threads 10 \
 --snp-weights \
 --out AT_all_samples_thinned_100_pcangsd