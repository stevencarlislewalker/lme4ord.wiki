

In this tutorial we will generate repeated sparse matrices for
specifying a mixed model, simulate from this model, and fit the model
to the simulated data.

### Matrix building

We simulate a sample of an ecological commuity consisting of `n = 10`
sites and `m = 50` species, and at each site `p = 2` environmental
variables are measured.


```r
n <- 10; m <- 50; p <- 2
```

The environmental variables are stored in a matrix `X`, given as
follows.


```r
X <- rRepSparse(n, p, n * p, n * p)
as.matrix(X, sparse = TRUE)
```

```
## 10 x 2 sparse Matrix of class "dgCMatrix"
##                             
##  [1,]  1.0857694 -0.64947165
##  [2,] -0.4527840  0.04672617
##  [3,]  0.7267507  1.75790309
##  [4,] -0.4333103 -0.83204330
##  [5,]  1.1519118 -1.16657055
##  [6,] -1.0655906  1.23830410
##  [7,] -1.2845994 -0.69095384
##  [8,] -0.5428883  0.56074609
##  [9,] -0.4295131 -0.23570656
## [10,] -0.2793463  0.99216037
```

