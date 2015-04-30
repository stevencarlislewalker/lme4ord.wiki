setwd("~/Documents/lme4git/lme4ord.wiki/repSparse/")

prelim <- readLines(".prelim")
intro <- readLines(".intro")
update <- readLines(".update")

source("wikiTableRow.R")

library(lme4ord)
example("repSparseSpecial")
fs <- source("findSpecials.R")$value
funcNames <- fs[,"cls"]
matNames <- sub("repSparse", "x", funcNames)
descrip <- fs[,"mn"]
exampleMats <- setNames(lapply(matNames, function(x) eval(parse(text = x))),
                        matNames)
imageDir <- "./figure/Repeated-sparse-matrices/"
imageFileNames <- paste(matNames, ".png", sep = "")
imagePaths <- setNames(paste(imageDir, imageFileNames, sep = ""),
                       matNames)
figDims <- 72 * 1
for(i in matNames) {
    png(imagePaths[[i]],
        width = figDims,
        height = figDims)
    print(image(exampleMats[[i]], plain = TRUE))
    dev.off()
}
create <- unname(mapply(wikiTableRow,
                        file = imageFileNames,
                        name = descrip,
                        func = funcNames,
                        page = descrip))


example("bind")
example("rep.repSparse")
example("kron")
example("subset.repSparse")
funcCombine <- c(paste(rep(c("rep", "bind"), each = 3),
                       "(..., type = ",
                       rep(c("diag", "row", "col"), 2), ")",
                       sep = ""),
                 "subset", "kron", "kr")
nameCombine <- c(paste(rep(c("Repeated ", ""), each = 3),
                       c("block diagonal", "row", "column",
                         "Block diagonal", "Row", "column"),
                       " bind", sep = ""),
                 "Expansive subsetting",
                 "Kronecker product",
                 "Khatri-Rao product")
types <- c("Diag", "Row", "Col")
exampleNames <- c(paste("bind", types, sep = ""),
                  paste("rep", types, sep = ""),
                  paste(c("subset", "kron", "kr"), "Example", sep = ""))
exampleMats <- setNames(lapply(exampleNames, function(x) eval(parse(text = x))),
                        exampleNames)
imageFileNames <- paste(exampleNames, ".png", sep = "")
imagePaths <- setNames(paste(imageDir, imageFileNames, sep = ""),
                       exampleNames)
for(i in exampleNames) {
    png(imagePaths[[i]],
        width = figDims,
        height = figDims)
    print(image(exampleMats[[i]], plain = TRUE))
    dev.off()
}
combine <- unname(mapply(wikiTableRow,
                         file = imageFileNames,
                         name = nameCombine,
                         func = funcCombine,
                         page = nameCombine))


library(grid)
library(gridExtra)
set.seed(1)
X <- rep(repSparseTri(c(1.5, 1), -0.01), 3, type = "diag")
arrowGrob <- linesGrob(y = unit(rep(0.5, 2), "npc"),
                       arrow = arrow(),
                       gp = gpar(lwd = 3))
updateGrob <- textGrob(label = "update",
                       y = unit(0.8, "npc"),
                       gp = gpar(cex = 2))
updateArrowGrob <- grobTree(arrowGrob, updateGrob)
png("./figure/Repeated-sparse-matrices/update.png", width = 3*figDims, height = figDims)
grid.arrange(image(X, plain = TRUE),
             updateArrowGrob,
             image(update(X, c(1, 2, -0.5)), plain = TRUE),
             ncol = 3)
dev.off()

overallTitle <- c("### ",
                  "_Sparse_, ",
                  "_repetitive_, ",
                  "_parameterizable_, ",
                  "_combinable_, ",
                  "and _updatable_ ",
                  "matrices for mixed models\n")

writeLines(c(paste(overallTitle, collapse = ""),
             intro,
             "\n### Creating repeated sparse matrices\n",
             "Example | Matrix | Constructor",
             "------- | ------ | -----------",
             create,
             "\n### Combining repeated sparse matrices\n",
             "Example | Operation | Function",
             "------- | --------- | --------",
             combine,
             "\n### Updating repeated sparse matrices\n",
             update), "Repeated-sparse-matrices.md")

