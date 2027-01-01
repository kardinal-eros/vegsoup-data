library(vegsoup)
require(bibtex)

path <- "~/Documents/vegsoup-data/berchtesgaden dta"
bib <- read.bib(file.path(path, "references.bib"), encoding = "UTF-8"); key <- bib$key

file <- file.path(path, "species.csv")
# promote to class "Species"

X <- species(file, sep = ",")
X <- X[, 1:4]

file <- file.path(path, "sites wide.csv")
# promote to class "Sites"
Y <- stackSites(file = file, sep = ",", dec = ".")
Y$value <- gsub(",", ".", Y$value)

file <- "~/Documents/vegsoup-standards/austrian standard list 2008/austrian standard list 2008.csv"
# promote to class "SpeciesTaxonomy"
XZ <- SpeciesTaxonomy(X, file.y = file)
# promote to class "Vegsoup"
obj <- Vegsoup(XZ, Y, coverscale = "domin")

#	coordinates in sites wide.csv are centroids of the polygons in sites.gpkg

obj$plsx <- 2
obj$plsy <- 2

#	order layer
layers(obj)	 <- c("sl", "hl")

#	site variable, plot names are year-site-plot (e.g. 2009-h1-01)
obj$site <- sapply(strsplit(rownames(obj), "-"), "[", 2)

names(obj)
#	assign result object
assign(key, obj)

#	richness
obj$richness <- richness(obj, "sample")

#	add citation
obj$author <- ifelse(length(bib$author) > 1, paste0(as.character(bib$author), collapse = ", "), as.character(bib$author))
obj$citation <- format(bib, style = "text")

#	save to disk
do.call("save", list(key, file = file.path(path, paste0(key, ".rda"))))
write.verbatim(obj, file.path(path, "transcript.txt"), sep = "", add.lines = TRUE, select = "richness")

#	tidy up
rm(list = ls()[-grep(key, ls())])
