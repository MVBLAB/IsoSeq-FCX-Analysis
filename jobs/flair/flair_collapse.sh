flair collapse --genome human_GRCh38.fasta --query ${bed_file}} \
--gtf gencode.v44.annotation.gtf --generate_map --check_splice --annotation_reliant generate \
--end_window 100 --isoformtss --support 2 --stringent --max_ends 5 --threads 50 --trust_ends --temp_dir ${tempdir} \
--reads ${reads_input} \
