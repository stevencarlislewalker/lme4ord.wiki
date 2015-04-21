SRCext := $(wildcard *.Rmd)
SRC := $(SRCext:.Rmd=)

all: $(SRC).md figure

$(SRC).md: $(SRC).Rmd
	Rscript -e "library(knitr); knit(\"$(SRC).Rmd\")"

figure: $(SRC).md
	rm -r -f figure/$(SRC)
	mv rmd/figure/$(SRC) figure/$(SRC)
	rm -r -f rmd
