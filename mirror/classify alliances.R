#	this script learns alliances from all classified relevés and suggests
#	alliances for relevés that are not classified (alliance.code UNC)
#	it needs package vegsoupForest, see https://github.com/kardinal-eros/vegsoupforest
#	run time is about 5 minutes, data sets are not changed

library(vegsoup)
library(vegsoupForest)
library(stringi)

rm(list = ls())

path <- "~/Documents/vegsoup-data"

#	alliances need at least that many relevés
min.plots <- 20
#	relevés need at least that many species
min.species <- 3

#	data sets that are not comparable: lichens or taxonomy and flora of other regions
ii <- c(
	"cape hallet lichen dta",
	"kalkalpen lichen dta",
	"salzkammergut lichen dta",
	"tauglboden lichen dta",
	"crete dta",
	"furka dta",
	"javakheti dta",
	"monte negro dta",
	"surina2004"
)

files <- list.files(path, pattern = "\\.rda$", recursive = TRUE, full.names = TRUE)
#	independent of the file system
d <- stri_trans_nfc(basename(dirname(files)))
stopifnot(all(ii %in% d))
#	file lfucode.rda is not a data set
files <- files[ !d %in% c(ii, "mirror") & !grepl("lfucode", files) ]

#	taxa of Turboveg data sets have names of the standard list
turboveg <- read.csv(file.path(path, "mirror", "translate turboveg.csv"),
	colClasses = "character")

#	reduce taxa to species, data sets differ in the use of subspecies
binomial <- function (x) {
	x <- gsub("×", "", x, fixed = TRUE)
	x <- gsub(" x ", " ", x, fixed = TRUE)
	x <- gsub("cf. ", "", x, fixed = TRUE)
	sapply(strsplit(trimws(x), " +"), function (x) {
		if (length(x) < 2) return(x[ 1 ])
		if (x[ 2 ] %in% c("species", "sp.", "spec.")) x[ 2 ] <- "sp."
		paste(x[ 1 ], sub(",$", "", x[ 2 ]))
	})
}

#	layers are assigned by name, mosses and lichens are pooled with herbs
layer <- function (x) {
	ifelse(grepl("^tl", x), "tl", ifelse(grepl("^sl", x), "sl", "hl"))
}

#	species and sites with the same names for all data sets
read <- function (file) {
	e <- new.env()
	load(file, envir = e)
	r <- lapply(mget(ls(e), envir = e), function (x) {
		if (!inherits(x, "Vegsoup")) return(NULL)
		s <- species(species(x))
		z <- taxonomy(taxonomy(x))
		taxon <- as.character(z$taxon[ match(s$abbr, z$abbr) ])
		if (grepl("^Staudinger", basename(file))) {
			i <- turboveg$matched.taxon[ match(s$abbr, paste0("X", turboveg$turboveg.nr)) ]
			taxon <- ifelse(is.na(i) | i == "", taxon, i)
		}
		#	cover in percent, presence/absence gets a constant
		cs <- coverscale(x)
		if (cs@name == "pa")
			cov <- rep(3, nrow(s))
		else if (is.null(cs@codes))
			cov <- as.numeric(s$cov)
		else
			cov <- cs@lims[ match(s$cov, cs@codes) ]
		stopifnot(!anyNA(cov), !anyNA(taxon))

		y <- sites(x)
		j <- c("alliance.code", "alliance", "association", "location", "date", "observer")
		y <- sapply(j, function (j) {
			if (j %in% names(y)) as.character(y[[ j ]]) else rep(NA_character_, nrow(y))
		}, simplify = FALSE)
		list(
			species = data.frame(plot = s$plot, taxon = binomial(taxon),
				layer = layer(s$layer), cov = cov),
			sites = data.frame(plot = rownames(x),
				dataset = stri_trans_nfc(basename(dirname(file))), y)
		)
	})
	list(species = do.call(rbind, lapply(r, "[[", "species")),
		sites = do.call(rbind, lapply(r, "[[", "sites")))
}

l <- lapply(files, read)
X <- do.call(rbind, lapply(l, "[[", "species"))
Y <- do.call(rbind, lapply(l, "[[", "sites"))
rownames(Y) <- NULL
stopifnot(!anyDuplicated(Y$plot))

#	each species has a single value per layer
X <- aggregate(cov ~ plot + taxon + layer, data = X, FUN = max)

#	number of species
Y$species <- as.vector(tapply(X$taxon, X$plot, function (x) length(unique(x)))[ Y$plot ])
Y <- Y[ Y$species >= min.species, ]

#	alliances used for training
Y$alliance.code[ is.na(Y$alliance.code) ] <- ""
n <- table(Y$alliance.code[ !Y$alliance.code %in% c("UNC", "") ])
alliances <- names(n)[ n >= min.plots ]
#	most frequent name of an alliance
name <- sapply(alliances, function (x) {
	names(which.max(table(Y$alliance[ Y$alliance.code == x ])))
})

#	build object
soup <- function (y) {
	x <- X[ X$plot %in% y$plot, ]
	x <- x[ order(x$plot, x$layer, x$taxon), ]
	z <- data.frame(abbr = make.names(unique(x$taxon)), taxon = unique(x$taxon))
	stopifnot(!anyDuplicated(z$abbr))
	x <- data.frame(plot = x$plot, abbr = make.names(x$taxon), layer = x$layer,
		cov = as.character(x$cov))
	#	coordinates are not needed
	y <- y[ c("plot", "dataset", "alliance.code") ]
	y$longitude <- y$latitude <- 0
	r <- Vegsoup(x, stackSites(y, schema = "plot"), z, coverscale = "percentage")
	#	square root of relative cover
	decostand(r) <- "hellinger"
	r
}

known <- soup(Y[ Y$alliance.code %in% alliances, ])
unc <- soup(Y[ Y$alliance.code == "UNC", ])
dataset <- setNames(as.character(known$dataset), rownames(known))

#	assign whole data sets to 10 folds of similar size, relevés of the same data
#	set are too similar to test the model
n <- sort(table(dataset), decreasing = TRUE)
fold <- setNames(integer(length(n)), names(n))
for (i in seq_along(n)) {
	size <- sapply(1:10, function (k) sum(n[ fold == k ]))
	fold[ i ] <- which.min(size)
}
foldid <- setNames(fold[ dataset ], names(dataset))

#	fit model
p <- VegsoupPartition(known, method = "external", clustering = "alliance.code")
model <- VegsoupForest(p, method = "glmnet", foldid = foldid)
model

#	test with held-out data sets, alliances of a single fold are skipped
v <- validate(model, missing.class = "omit")
v$accuracy
v$skipped
v$by.class

#	is the correct alliance among the first three suggestions?
code <- setNames(as.character(known$alliance.code), rownames(known))
code <- code[ rownames(v$probabilities) ]
use <- !code %in% v$skipped$class
first <- function (p) t(apply(p, 1, function (x) order(x, decreasing = TRUE)[ 1:3 ]))
k <- first(v$probabilities)
k[] <- colnames(v$probabilities)[ k ]
mean(rowSums(k == code)[ use ] > 0)

#	how reliable are probabilities?
level <- function (x) cut(x, c(0, 0.6, 0.8, 1), labels = c("low", "medium", "high"),
	include.lowest = TRUE)
b <- data.frame(level = level(apply(v$probabilities, 1, max)), correct = k[ , 1 ] == code)
aggregate(correct ~ level, data = b[ use, ], FUN = function (x) c(n = length(x), rate = mean(x)))

#	suggestions
P <- probability(model, newdata = unc)
P <- P[ !is.na(P[ , 1 ]), ]
k <- first(P)
r <- Y[ match(rownames(P), Y$plot), ]
r <- data.frame(r[ c("dataset", "plot", "location", "date", "observer", "species", "association") ],
	alliance.code = alliances[ k[ , 1 ] ],
	alliance = name[ alliances[ k[ , 1 ] ] ],
	probability = round(P[ cbind(1:nrow(P), k[ , 1 ]) ], 2),
	level = level(P[ cbind(1:nrow(P), k[ , 1 ]) ]),
	alliance.code.2 = alliances[ k[ , 2 ] ],
	probability.2 = round(P[ cbind(1:nrow(P), k[ , 2 ]) ], 2),
	alliance.code.3 = alliances[ k[ , 3 ] ],
	probability.3 = round(P[ cbind(1:nrow(P), k[ , 3 ]) ], 2))
stopifnot(identical(colnames(P), alliances))
r <- r[ order(-r$probability, r$dataset, r$plot), ]
table(r$level)

#	save to disk
write.csv(r, file.path(path, "mirror", "classify alliances suggestions.csv"),
	row.names = FALSE, na = "", fileEncoding = "UTF-8")
write.csv(v$by.class, file.path(path, "mirror", "classify alliances test.csv"),
	row.names = FALSE, na = "")
