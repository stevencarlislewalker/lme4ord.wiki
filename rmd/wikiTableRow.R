wikiTableRow <- function(link = "https://github.com/stevencarlislewalker/lme4ord/wiki/",
                         page = "rep",
                         path = "rmd/figure/Repeated-sparse-matrices/",
                         file = "links-1.png",
                         name = "Identity",
                         func = "repSparseIdent") {
    .prt1 <- "<a href="
    .prt2 <- "<img src="
    .prt3 <- "border=\"0\" alt=\"link\"></a> | "
    cat(paste(.prt1, "\"", link, page, "\">",
              .prt2, "\"", path, file, "\" ",
              .prt3, "[", name, "](", link, page, ") | [",
              func, "] (", link, page, ")", sep = ""), "\n")
}

wikiTableRow(file = "combine-1.png", name = "Block diagonal",
             func = "rep(..., type = \"diag\")")

