module load bamtools
bamtools filter -in ${1}_ccs.bam -out ${1}_ccs.filt.bam -tag "rq":">=0.99"
