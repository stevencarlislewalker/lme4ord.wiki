

Building-block matrices are constructed using the `repSparse`
function, which is very similar to the `sparseMatrix` function in the
`Matrix` package. The main difference is that (in triplet format)
`sparseMatrix` takes row indices, column indices, and values, whereas
`repSparse` takes row indices, column indices, value indices, and
values.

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
## [1] -1.386316556 -0.008971072
## 
## row, column, and value indices (with associated values):
##   rowInds colInds valInds         vals
## 1       0       0       1 -1.386316556
## 2       1       0       2 -0.008971072
## 3       2       1       2 -0.008971072
```

```r
as(X, "sparseMatrix")
```

```
## 3 x 2 sparse Matrix of class "dgCMatrix"
##                               
## [1,] -1.386316556  .          
## [2,] -0.008971072  .          
## [3,]  .           -0.008971072
```
Here we see the difference between repeated sparse matrices and sparse
matrices, as the former can have fewer unique values than nonzero
values. The first benefit of this approach is that one may update just
the repeated values, and have all of the non-zero values filled in, as
the following example shows.

```r
(Xup <- update(X, rnorm(2)))
```

```
## Repeated sparse matrix
## ----------------------
## dimensions:
##  3 rows and 2 columns
##  3 nonzero values
##  2 repeated values
##  2 parameters
## 
## repeated values:
## [1]  0.8371862 -1.1028343
## 
## initial parameters:
## [1] -1.386316556 -0.008971072
## 
## row, column, and value indices (with associated values):
##   rowInds colInds valInds       vals
## 1       0       0       1  0.8371862
## 2       1       0       2 -1.1028343
## 3       2       1       2 -1.1028343
```

```r
as(Xup, "sparseMatrix")
```

```
## 3 x 2 sparse Matrix of class "dgCMatrix"
##                          
## [1,]  0.8371862  .       
## [2,] -1.1028343  .       
## [3,]  .         -1.102834
```

