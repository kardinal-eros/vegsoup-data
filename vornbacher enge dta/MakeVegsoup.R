library(vegsoup)
require(bibtex)

path <- "~/Documents/vegsoup-data/vornbacher enge dta"
bib <- read.bib(file.path(path, "references.bib"), encoding = "UTF-8"); key <- bib$key

file <- file.path(path, "species.csv")
# promote to class "Species"
X <- species(file, sep = ",")[, 1:4]

file <- file.path(path, "sites wide.csv")
# promote to class "Sites"
Y <- stackSites(file = file, sep = ",")

file <- "~/Documents/vegsoup-standards/austrian standard list 2008/austrian standard list 2008.csv"
# promote to class "SpeciesTaxonomy"
XZ <- SpeciesTaxonomy(X, file.y = file)

# promote to class "Vegsoup"
obj <- Vegsoup(XZ, Y, coverscale = "braun.blanquet")

#	aspect "F" (flat) becomes FALSE if there is no other value, restore the text
obj$expo <- sub("^FALSE$", "F", as.character(obj$expo))

#	order layer
layers(obj) <- c("tl1", "tl2", "sl", "hl")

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

