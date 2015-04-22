


```r
library(lme4ord)
library(gridExtra)
```

```
## Loading required package: grid
```

```r
(origPars <- c(1, -0.5, 1))
```

```
## [1]  1.0 -0.5  1.0
```

```r
X <- repSparse(rowInds = c(1, 2, 2),
               colInds = c(1, 1, 2),
               valInds = 1:3,
               vals    = origPars)
Y <- rep(X, 10, type = "diag")
(newPars <- c(0.1, -1, 0))
```

```
## [1]  0.1 -1.0  0.0
```

```r
grid.arrange(image(X),
             image(Y),
             image(update(X, newPars)),
             image(update(Y, newPars)), ncol = 2)
```

![plot of chunk unnamed-chunk-2](rmd/figure/rep/unnamed-chunk-2-1.png) 
