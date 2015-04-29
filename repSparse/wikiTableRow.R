wikiTableRow <- function(link = "https://github.com/stevencarlislewalker/lme4ord/wiki/",
                         page = "rep",
                         path = "repSparse/figure/Repeated-sparse-matrices/",
                         file = "links-1.png",
                         name = "Identity",
                         func = "repSparseIdent") {
    .prt1 <- "<a href="
    .prt2 <- "<img src="
    .prt3 <- "border=\"0\" alt=\"link\"></a> | "
    ans <- paste(.prt1, "\"", link, page, "\">",
                 .prt2, "\"", path, file, "\" ",
                 .prt3, "[", name, "](", link, page, ") | [",
                 func, "] (", link, page, ")", sep = "")
    return(ans)
}




if(FALSE) {
specialNames <- source("~/Documents/lme4git/lme4ord.wiki/repSparse/findSpecials.R")$value

fileCreate <- paste("create-", 1:7, ".png", sep = "")
fileCombine <- paste("combine-", 1:9, ".png", sep = "")
funcCreate <- paste("repSparse",
                    c("", "Ident", "Diag", "Tri", "Symm", "CompSymm", "OneOffDiag"),
                    sep = "")
funcCombine <- c(paste(rep(c("rep", "bind"), each = 3),
                       "(..., type = ",
                       rep(c("diag", "row", "col"), 2), ")",
                       sep = ""),
                 "subset", "kron", "kr")
nameCreate <- c("General", "Identity", "Diagonal", "Triangular",
                "Symmetrical", "Compound symmetry", "One off diagonal")
nameCombine <- c(paste(rep(c("Repeated ", ""), each = 3),
                       c("block diagonal", "row", "column",
                         "Block diagonal", "Row", "column"),
                       " bind", sep = ""),
                 "Expansive subsetting",
                 "Kronecker product",
                 "Khatri-Rao product")

trash <- mapply(wikiTableRow, file = fileCreate, name = nameCreate, func = funcCreate)
trash <- mapply(wikiTableRow, file = fileCombine, name = nameCombine, func = funcCombine)

}
