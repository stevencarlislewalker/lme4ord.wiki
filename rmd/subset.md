

Begin with the matrix, `X`, of two axis scores (columns) over three
species (rows).

```r
(X <- repSparse(rowInds = 1:3,
                colInds = rep(1:2, c(2, 1)),
                valInds = rep(1:2, c(1, 2)),
                vals    = rnorm(2)))
```

```
## Repeated sparse matrix
## ----------------------
## dimensions:
##  3 rows and 2 columns
##  3 nonzero values
##  2 repeated values
## 
## repeated values:
## [1] -0.9331267  1.0521168
## 
## row, column, and value indices (with associated values):
##   rowInds colInds valInds       vals
## 1       0       0       1 -0.9331267
## 2       1       0       2  1.0521168
## 3       2       1       2  1.0521168
```
We then imagine that this matrix of loadings scores
is expanded over 4 sites, according to the following grouping factor.

```r
(fac <- factor(letters[rep(sample(3), 4)]))
```

```
##  [1] a b c a b c a b c a b c
## Levels: a b c
```
We can then expand the axis score matrix over these sites.

```r
Z <- subset(X, as.integer(fac))
as.matrix(t(Z))
```

```
##            [,1]     [,2]     [,3]       [,4]     [,5]     [,6]       [,7]
## [1,] -0.9331267 1.052117 0.000000 -0.9331267 1.052117 0.000000 -0.9331267
## [2,]  0.0000000 0.000000 1.052117  0.0000000 0.000000 1.052117  0.0000000
##          [,8]     [,9]      [,10]    [,11]    [,12]
## [1,] 1.052117 0.000000 -0.9331267 1.052117 0.000000
## [2,] 0.000000 1.052117  0.0000000 0.000000 1.052117
```
And the really nice thing is we can update it by just passing the
three unique species scores, which are repeated throughout the
matrix.

```r
as.matrix(update(t(Z), rnorm(2)))
```

```
##           [,1]       [,2]       [,3]      [,4]       [,5]       [,6]
## [1,] 0.4885354 -0.1649039  0.0000000 0.4885354 -0.1649039  0.0000000
## [2,] 0.0000000  0.0000000 -0.1649039 0.0000000  0.0000000 -0.1649039
##           [,7]       [,8]       [,9]     [,10]      [,11]      [,12]
## [1,] 0.4885354 -0.1649039  0.0000000 0.4885354 -0.1649039  0.0000000
## [2,] 0.0000000  0.0000000 -0.1649039 0.0000000  0.0000000 -0.1649039
```

```r
image(Z)
```

![plot of chunk unnamed-chunk-5](rmd/figure/subset/unnamed-chunk-5-1.png) 
