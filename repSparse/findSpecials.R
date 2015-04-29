initwd <- getwd()
setwd("~/Documents/lme4git/lme4ord/R/")
rl <- readLines("repSparse.R")
setwd(initwd)

                                        # restrict to special matrices
                                        # section
hd <- grep("## Construct special matrices", rl)
bnds <- grep("## ---", rl)
indsRng <- do.call(seq, as.list(bnds[which(bnds == (hd - 1)) + c(1, 2)]))
rlSpecial <- rl[indsRng]

                                        # find special matrix classes
soc <- grep("setOldClass", rlSpecial, value = TRUE)
cls <- sub("\")", "", sub("setOldClass(\"", "", soc, fixed = TRUE))
                                        # find special matrix names
mn <- sub("    ## MATNAME: ", "", grep("MATNAME", rlSpecial, value = TRUE))


cbind(cls = cls, mn = mn)

