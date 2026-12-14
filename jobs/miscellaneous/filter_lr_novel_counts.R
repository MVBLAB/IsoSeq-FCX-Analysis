library(data.table)

# Load Quantify Counts Matrix
x = data.frame(fread("merged.counts.tsv"), check.names = F)
countsids = x$superPBID

# Load passed transcripts from SQANTI3
sq = read.table("filter_final_inclusion-list.txt")


x1$tx = transcripts <- gsub("_[^_]+$", "", x$superPBID)
x1$tx = gsub("_[^_]+$", "", x$superPBID)
x$tx = gsub("_[^_]+$", "", x$superPBID)
x1 = x[x$tx %in% sq$V1 ,]

x1_novel = x1[-grep("ENST", rownames(x1)) ,]
x1_ann = x1[grep("ENST", rownames(x1)) ,]

x1_novel_filte = x1_novel[keep ,]

identical(colnames(x1_ann), colnames(x1_novel_filte))
x2 = rbind(x1_ann ,x1_novel_filte)

write.table(x2, "txids_novel_filt", quote = F)