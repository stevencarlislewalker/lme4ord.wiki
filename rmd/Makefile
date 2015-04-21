SRC := repSparse

all: $(SRC).md git

$(SRC).md: $(SRC).Rmd
	Rscript -e "library(knitr); knit(\"$(SRC).Rmd\")"
	make rmfig
	mv rmd/figure/ figure/
	rm -r rmd

git: 
	git add figure $(SRC).md

rmfig:
	git rm -r -f figure
