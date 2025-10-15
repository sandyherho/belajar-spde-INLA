library(INLA)

data("SPDEtoy") # cont. over space but only measured sparesly (e.g. rainfall, temp)
SPDEtoy_sp <- SPDEtoy
coordinates(SPDEtoy_sp) <- ~ s1 + s2
bubble(SPDEtoy_sp, "y", key.entries = c(5, 7.5, 10, 12.5, 15), 
       maxsize = 2, xlab = "s1", ylab = "s2")

# linear model fitting
mo <- inla(y ~ s1 + s2, data=SPDEtoy)
