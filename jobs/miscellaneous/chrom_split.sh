while read chromosome; do
    echo "Current chromosome: $chromosome"
    input="all.samples.corrected.bed"
    output="${chromosome}_all.samples.corrected.bed"
    awk -F '\t' '$1 == "'"${chromosome}"'"' "$input" > "$output"
done < "chromosomes"
