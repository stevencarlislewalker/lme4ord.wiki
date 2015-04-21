SRC := Repeated-sparse-matrices

all: $(SRC).md

$(SRC).md: $(SRC).Rmd
	Rscript -e "library(knitr); knit(\"$(SRC).Rmd\")"
	git mv rmd/figure/ figure/
	rm -r rmd
	git mv $(SRC).md ../$(SRC).md


