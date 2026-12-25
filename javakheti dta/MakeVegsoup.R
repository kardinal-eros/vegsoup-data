library(vegsoup)
require(bibtex)

path <- "~/Documents/vegsoup-data/javakheti dta"
bib <- read.bib(file.path(path, "references.bib"), encoding = "UTF-8"); key <- bib$key

file <- "~/Documents/vegsoup-data/javakheti dta/species.csv"
# promote to class "Species"
X <- species(file, sep = ",")
X <- X[, 1:4]

file <- "~/Documents/vegsoup-data/javakheti dta/sites wide.csv"
# promote to class "Sites"
Y <- stackSites(file = file, sep = ",", dec = ".")

file <- "~/Documents/vegsoup-data/javakheti dta/taxonomy.csv"
# promote to class "SpeciesTaxonomy"
XZ <- SpeciesTaxonomy(X, file.y = file, sep = ",")
# promote to class "Vegsoup"
obj <- Vegsoup(XZ, Y, coverscale = "braun.blanquet")

#	unique plots names
#	we allready use ds (dachstein dta) and kb (kupuzinerberg dta)
rownames(obj) <- paste(key, rownames(obj), sep = ":")

#	assign result object
assign(key, obj)

#	richness
obj$richness <- richness(obj, "sample")

#	save to disk
do.call("save", list(key, file = file.path(path, paste0(key, ".rda"))))
write.verbatim(obj, file.path(path, "transcript.txt"), sep = "",
	add.lines = TRUE, table.nr = TRUE)

#	tidy up
rm(list = ls()[-grep(key, ls())])
