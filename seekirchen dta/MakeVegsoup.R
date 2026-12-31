library(vegsoup)
library(vegit)
require(bibtex)

path <- "~/Documents/vegsoup-data/seekirchen dta"
bib <- read.bib(file.path(path, "references.bib"), encoding = "UTF-8"); key <- bib$key

file <- file.path(path, paste0(key, ".xml"))

#	build object from turboveg XML file
obj <- read.XML(file)

#	harmonize coverscales
#	turboveg defines cover code "x"	but this is not used
#	we tweek the objects coverscale
coverscale(obj[[1]]) <- "braun.blanquet"
coverscale(obj[[2]]) <- "braun.blanquet"

obj <- do.call("bind", obj)

#	assign coordiantes
obj$longitude <- char2dd(obj$e_coord)
obj$latitude <- char2dd(obj$n_coord)
obj$accuracy <- 50 # estimated
coordinates(obj) <- ~longitude+latitude
proj4string(obj) <- CRS("+init=epsg:4326")

#	recode layer
obj <- turbovegLayers(obj, "hl") # no layer is herb layer

#	collapse juveniles layers, by name, independent of the layer order
obj <- layers(obj, collapse = ifelse(layers(obj) == "jl", "hl", layers(obj)))

#	order layers
layers(obj) <- c("ml", "hl", "sl1", "sl2", "tl3", "tl2", "tl1")

#	assign alliances, see README of vegsoup-data for column names
file <- file.path(path, "alliances.csv")
Z <- read.csv(file, colClasses = "character")
ii <- match(rownames(obj), Z$plot)
stopifnot(!any(is.na(ii)))
obj$alliance.code <- Z$alliance.code[ii]
obj$alliance <- Z$alliance[ii]

#	Turboveg calls it altitude
names(obj)[ names(obj) == "altitude" ] <- "elevation"

#	assign result object
assign(key, obj)

#	richness
obj$richness <- richness(obj, "sample")

#	add citation
obj$author <- ifelse(length(bib$author) > 1, paste0(as.character(bib$author), collapse = ", "), as.character(bib$author))
obj$citation <- format(bib, style = "text")

#	save to disk
do.call("save", list(key, file = file.path(path, paste0(key, ".rda"))))
write.verbatim(obj, file.path(path, "transcript.txt"), select = "richness",
	sep = "", add.lines = TRUE, table.nr = TRUE)

#	tidy up
rm(list = ls()[-grep(key, ls())])
