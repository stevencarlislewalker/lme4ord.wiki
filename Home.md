The idea behind `lme4ord` is to provide a flexible platform (and maybe one day an API) for using `lme4` computational machinery to fit generalized linear mixed models to ecological community data.  The reason for this package is that I have found that (1) community data requires more flexibility than the standard `lme4` interface can provide but that (2) `lme4` can usually be hacked to fit the required model.  Although I am a community ecologist, it is likely that `lme4ord` is more broadly useful.   However, as a community ecologist am mostly interested in the following types of models:

1. Factor analytic and structural equation latent variable models.
2. Models with phylogenetic correlations
3. Models with spatial correlations

The package is currently organized around the `mkGeneralGlmerDevfun` function, which allows one to fit a generalized linear mixed model by directly specifying the components of the linear predictor:

![mmeqn](https://github.com/stevencarlislewalker/lme4ord/wiki/tex/mmeqn.png)

where

![mmdef](https://github.com/stevencarlislewalker/lme4ord/wiki/tex/mmdef.png)

More detail about the structure we have in mind is given [here](https://github.com/stevencarlislewalker/lme4ord/wiki/Generalized-random-effects-terms).

In addition, there are other higher level functions for fitting specific kinds of models.  Currently those available include:

1. `glmerc`:  Generalized linear mixed model with custom covariance over grouping factor levels
2. `glmerf`:  Generalized linear mixed model with factor loadings
