SRC := repSparse

all: $(SRC).md git

$(SRC).md: $(SRC).Rmd
	Rscript -e "library(knitr); knit(\"$(SRC).Rmd\")"
	make rmfig
	mv rmd/figure/ figure/
	rm -r rmd
	mv $(SRC).md ../Repeated-sparse-matrices.md

git: 
	git add figure ../Repeated-sparse-matrices.md

rmfig:
	git rm -r -f figure
