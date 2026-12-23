require(vegsoup)
require(linktaxa)

path <- "~/Documents/vegsoup-data/griesher1993"

#	main table
file <- file.path(path, "Griehser1993Tab1.txt")
X <- read.verbatim(file, colnames = "Aufnahmenummer")

#	species names
x <- rownames(X)

#	taxonomic reference
file <- "~/Documents/vegsoup-standards/austrian standard list 2008/austrian standard list 2008.csv"
yy <- read.csv2(file, colClasses = "character")
y <- yy$taxon

#	NOT RUN:
if (FALSE) {
	x <- str_trim(x)
	x[x == ""] <- NA

	xy <- linktaxa(x, y, order = FALSE)
#	must manually edit results
	write.csv(xy, file.path(path, "translate.csv"), row.names = FALSE)
#	backup

#	read and join abbr
	x <- read.csv2(file.path(path, "translate.csv"),
		colClasses = "character", sep = ",")
	x$abbr <- yy$abbr[match(x$matched.taxon, y)]
	nas <- is.na(x$abbr)
	if (any(nas)) {
		x[nas, ]
		stop()	
	}
#	overwrite file
	write.csv(x, file.path(path, "translate.csv"),	row.names = FALSE)
}

#	additional species were manually assigend
#	see 'Griehser1993Tab1FooterSpecies.csv'