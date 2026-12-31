library(vegsoup)
library(bibtex)


path <- "/Users/roli/Documents/vegsoup-data/eckkrammer2003"
bib <- read.bib(file.path(path, "references.bib"), encoding = "UTF-8"); key <- bib$key

source(file.path(path, "MakeVegsoup 1.R"))
source(file.path(path, "MakeVegsoup 2.R"))
source(file.path(path, "MakeVegsoup 3.R"))

obj <- vegsoup::bind(tab1, tab2, tab3)

#	order layer
layers(obj)	 <- c("sl", "hl", "ml")

#	unique rownames created by scripts MakeVegsoup *.R


#	assign alliances, see README of vegsoup-data for column names
file <- file.path(path, "alliances.csv")
Z <- read.csv(file, colClasses = "character")
ii <- match(rownames(obj), Z$plot)
stopifnot(!any(is.na(ii)))
obj$alliance.code <- Z$alliance.code[ii]
obj$alliance <- Z$alliance[ii]

#	assign result object
assign(key, obj)

#	richness
obj$richness <- richness(obj, "sample")

#	add citation
obj$author <- ifelse(length(bib$author) > 1, paste0(bib[[ 1 ]]$author, collapse = ", "), bib[[ 1 ]]$author)
obj$citation <- format(bib[[ 1 ]], style = "text")

#	save to disk
do.call("save", list(key, file = file.path(path, paste0(key, ".rda"))))

write.verbatim(obj, file.path(path, "transcript.txt"), sep = "",
	add.lines = TRUE, table.nr = TRUE)

#	tidy up
rm(list = ls()[-grep(key, ls())])
