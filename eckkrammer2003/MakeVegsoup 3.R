require(vegsoup)

file <- file.path(path, "species wide 3.csv")
X0 <- stackSpecies(file = file, schema = c("abbr", "layer", "taxon"), sep = ",")[, 1:4]

file <- file.path(path, "footer species 3.csv")
X1 <- read.csv2(file, colClasses = "character", sep = ",")
X1 <- X1[, -grep("taxon", names(X1))]
X1 <- species(X1)
X <- vegsoup::bind(X0, X1)

file <- file.path(path, "sites wide 3.csv")
Y <- stackSites(file = file, sep = ",")

file <- "~/Documents/vegsoup-standards/austrian standard list 2008/austrian standard list 2008.csv"
XZ <- SpeciesTaxonomy(x = X, file.y = file)

obj <- Vegsoup(XZ, Y, coverscale = "braun.blanquet2")

#	unique rownames
rownames(obj) <- paste(key, "Tab3", sprintf("%03d", as.numeric(rownames(obj))), sep = ":")

tab3 <- obj
