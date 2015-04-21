

### Subscripting

Begin with the following simple example matrix, of two axis scores
(columns) over three species (rows).

```r
nSpecies <- 3
X <- repSparse(1:nSpecies,
               rep(1:2, c(2, nSpecies - 2)),
               1:nSpecies, rep(1, nSpecies))
as.matrix(X, sparse = TRUE)
```

```
## 3 x 2 sparse Matrix of class "dgCMatrix"
##         
## [1,] 1 .
## [2,] 1 .
## [3,] . 1
```
We then imagine that this matrix of loadings scores is expanded over 4
sites, according to the following grouping factor.

```r
nSites <- 4
(fac <- factor(letters[rep(sample(nSpecies), nSites)]))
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
##      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8] [,9] [,10] [,11] [,12]
## [1,]    1    1    0    1    1    0    1    1    0     1     1     0
## [2,]    0    0    1    0    0    1    0    0    1     0     0     1
```
And the really nice thing is we can update it by just passing the
three unique species scores, which are repeated throughout the
matrix.

```r
as.matrix(update(t(Z), rnorm(nSpecies)))
```

```
##          [,1]     [,2]      [,3]     [,4]     [,5]      [,6]     [,7]
## [1,] 1.387784 1.176987  0.000000 1.387784 1.176987  0.000000 1.387784
## [2,] 0.000000 0.000000 -1.073375 0.000000 0.000000 -1.073375 0.000000
##          [,8]      [,9]    [,10]    [,11]     [,12]
## [1,] 1.176987  0.000000 1.387784 1.176987  0.000000
## [2,] 0.000000 -1.073375 0.000000 0.000000 -1.073375
```
