library(linktaxa)
#	not run

if (FALSE) {
xx <- read.csv2("~/Documents/vegsoup-data/medicus2010/species wide 2.csv",
	colClasses = "character", sep = ",")
x <- xx$taxon	
yy <- read.csv2("~/Documents/vegsoup-standards/austrian standard list 2008/austrian standard list 2008.csv", colClasses = "character")
y <- yy$taxon

#	main table
xy <- linktaxa(x, y, order = FALSE)
#	edited results stored as taxon2standard.csv
write.csv(xy, "~/Documents/vegsoup-data/medicus2010/taxon2standard 2.csv")

x <- read.csv2("~/Documents/vegsoup-data/medicus2010/taxon2standard 2.csv",
	colClasses = "character", sep = ",")
a <- yy$abbr[match(x$matched.taxon, y)]
#	saved and pasted into table
write.csv(a, "~/Documents/vegsoup-data/medicus2010/tmp.csv")


}