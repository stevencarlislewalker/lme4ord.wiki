

### Introduction

Many contemporary mixed models and latent variable models involve
large matrices, which at each iteration of an optimization algorithm
need to (1) have their values updated and (2) be involved in matrix
algebra.  Fortunately these large matrices have structure that can be
exploited for developing better fitting algorithms.  The first type of
structure is that these matrices are constructed by applying a small
number of simple operations on relatively small building-block
matrices.  This basis in build-block matrices makes it simpler to
update mixed model matrices.  The second type of structure is that
these mixed model matrices are often sparse, in that they contain a
relatively large number of zeros.  This sparsity allows for more
efficient matrix operations involved in the fitting proceedure.  There
is quite alot of machinery in the `Matrix` package for exploiting
sparcity, and this machinery is used in mixed-model packages such as
`lme4`, which `lme4ord` is based on.  There is less machinery for
exploiting the building-block property of mixed-model matrices.  The
`repSparse` objects in the `lme4ord` package is an attempt to develop
such machinery.

### Creating repeated sparse matrices




Example           | Matrix | Constructor
------------------|--------|-------------
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/create-1.png" border="0" alt="link"></a> | [General](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [repSparse] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/create-2.png" border="0" alt="link"></a> | [Identity](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [repSparseIdent] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/create-3.png" border="0" alt="link"></a> | [Diagonal](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [repSparseDiag] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/create-4.png" border="0" alt="link"></a> | [Triangular](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [repSparseTri] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/create-5.png" border="0" alt="link"></a> | [Symmetrical](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [repSparseSymm] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/create-6.png" border="0" alt="link"></a> | [Compound symmetry](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [repSparseCompSymm] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/create-7.png" border="0" alt="link"></a> | [One off diagonal](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [repSparseOneOffDiag] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 

### Combining repeated sparse matrices



Example           | Operation | Function
------------------|-----------|---------
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/combine-1.png" border="0" alt="link"></a> | [Repeated block diagonal bind](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [rep(..., type = diag)] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/combine-2.png" border="0" alt="link"></a> | [Repeated row bind](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [rep(..., type = row)] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/combine-3.png" border="0" alt="link"></a> | [Repeated column bind](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [rep(..., type = col)] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/combine-4.png" border="0" alt="link"></a> | [Block diagonal bind](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [bind(..., type = diag)] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/combine-5.png" border="0" alt="link"></a> | [Row bind](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [bind(..., type = row)] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/combine-6.png" border="0" alt="link"></a> | [column bind](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [bind(..., type = col)] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/combine-7.png" border="0" alt="link"></a> | [Expansive subsetting](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [subset] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/combine-8.png" border="0" alt="link"></a> | [Kronecker product](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [kron] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 
<a href="https://github.com/stevencarlislewalker/lme4ord/wiki/rep"><img src="rmd/figure/Repeated-sparse-matrices/combine-9.png" border="0" alt="link"></a> | [Khatri-Rao product](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [kr] (https://github.com/stevencarlislewalker/lme4ord/wiki/rep) 


### Updating repeated sparse matrices

![plot of chunk update](rmd/figure/Repeated-sparse-matrices/update-1.png) 

Operation | Function
----------|---------
[Update repSparse object](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [update](https://github.com/stevencarlislewalker/lme4ord/wiki/rep)
[Update sparseMatrix object](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [mkSparseTrans](https://github.com/stevencarlislewalker/lme4ord/wiki/rep)
[Reset initial parameters](https://github.com/stevencarlislewalker/lme4ord/wiki/rep) | [setInit](https://github.com/stevencarlislewalker/lme4ord/wiki/rep)


