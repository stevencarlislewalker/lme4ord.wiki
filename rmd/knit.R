library(knitr)
rmdFiles <- grep(".Rmd", list.files(), value = TRUE)
trash <- lapply(rmdFiles, knit)
figDirs <- sub(".Rmd", "", rmdFiles)
figDirsKeep <- paste("figure/", figDirs, "/", sep = "")
figDirsThrow <- paste("rmd/", figDirsKeep, sep = "")
trash <- lapply(paste("rm -r -f", figDirsKeep), system)
dirsToCheck <- grep("rmd", list.dirs(full.names = FALSE), value = TRUE)
dirsToCheck <- c(dirsToCheck, paste(dirsToCheck, "/", sep = ""))
movers <- figDirsThrow %in% dirsToCheck
trash <- lapply(paste("mv", figDirsThrow[movers], figDirsKeep[movers]), system)
system("rm -r -f rmd")

