NUMBER=$1


for k in {2..20}
do
 python /sw/arch/eb/software/fastStructure/1.0-foss-2023a-Python-2.7.18/structure.py \
  -K $k \
  --input=merged_all_samples_extra_Liuetal2026_thinned_100kb \
  --output=runs_merged_all_samples_extra_Liuetal2026_thinned_100kb_1/merged_all_samples_extra_Liuetal2026_thinned_100kb_1_K \
  --cv=10 \
  --format=bed \
  --full
done