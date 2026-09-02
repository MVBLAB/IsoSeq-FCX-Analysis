temp_file="temp_sh_file.sh"

while read sample; do 
    short_read_path=path/to/short/reads
    output=${sample}

    touch ${temp_file}
    echo "#!/bin/bash" >> ${temp_file}
    echo "#SBATCH --job-name=junctions_from_sam" >> ${temp_file}
    echo "#SBATCH --account=default" >> ${temp_file}
    echo "#SBATCH --partition=cpu-short" >> ${temp_file}
    echo "#SBATCH --mail-type=ALL" >> ${temp_file}
    echo "#SBATCH --mail-user=udine.evan@mayo.edu" >> ${temp_file}
    echo "#SBATCH --ntasks=1" >> ${temp_file}
    echo "#SBATCH --cpus-per-task=16" >> ${temp_file}
    echo "#SBATCH --output=%j.out" >> ${temp_file}
    echo "#SBATCH --error=%j.err" >> ${temp_file}
    echo "#SBATCH --time=04:00:00" >> ${temp_file}
    echo "#SBATCH --mem=400G" >> ${temp_file}

    echo "junctions_from_sam -s $short_read_path -n $output" >> ${temp_file}

    sbatch ${temp_file}

    rm ${temp_file}

done < shortread.ids
