`lme4` has the concept of a random effects term, which are the bracketed terms in formulas of the following form.

```r
respVar ~ explVar1 + explVar2 + (explVar1 | grpFac1) + (explVar2 | grpFac2)
```

For each such term there is a model matrix (denoted with letter 'M') that arises from parsing the portion to the left of the bar, and an indicator matrix (denoted with letter 'J') that arises by parsing the portion to the right.  In `lme4ord` one idea is to extend this to the following.

![commeqn](https://github.com/stevencarlislewalker/lme4ord/wiki/tex/commeqn.png)

The matrices denoted with the letter 'K' are structure matrices (e.g. edge-tip relationship matrices for a phylogeny).
