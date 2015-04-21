SRCext := $(wildcard *.Rmd)
SRC := $(SRCext:.Rmd=)

all: $(SRC).md figure

$(SRC).md: $(SRC).Rmd
	Rscript -e "library(knitr); knit(\"$(SRC).Rmd\")"

figure: $(SRC).md
	rm -r -f figure/
	mv rmd/figure/ figure/
	rm -r -f rmd
