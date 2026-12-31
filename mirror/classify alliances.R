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
#	relevés are atypical if they are less similar to all relevés used for training,
#	or if a smaller share of their species is known (39 % instead of 65 % correct
#	suggestions for held-out data sets)
min.similarity <- 0.5
min.known <- 0.8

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

#	classes of vegetation are the first letters of the code, they are more reliable
class.code <- substr(alliances, 1, 3)
classes <- function (p) t(rowsum(t(p), class.code))
stopifnot(identical(colnames(v$probabilities), alliances))
C <- classes(v$probabilities)
b <- data.frame(level = level(apply(C, 1, max)),
	correct = colnames(C)[ max.col(C, ties.method = "first") ] == substr(code, 1, 3))
mean(b$correct[ use ])
aggregate(correct ~ level, data = b[ use, ], FUN = function (x) c(n = length(x), rate = mean(x)))

#	compare relevés with those used for training: most similar relevé and share of
#	species that are known, values of x are square roots of relative cover
M <- as.matrix(reference(model))
compare <- function (x) {
	j <- intersect(colnames(x), colnames(M))
	s <- tcrossprod(x[ , j, drop = FALSE ], M[ , j, drop = FALSE ])
	i <- max.col(s, ties.method = "first")
	data.frame(similar = rownames(M)[ i ], similarity = s[ cbind(seq_along(i), i) ],
		known = rowSums(x[ , j, drop = FALSE ] > 0) / rowSums(x > 0))
}
#	the model knows no other alliances than those used for training and suggests one
#	of them in any case, relevés with unusual species composition need attention
atypical <- function (x) x$similarity < min.similarity | x$known < min.known

#	suggestions
P <- probability(model, newdata = unc)
P <- P[ !is.na(P[ , 1 ]), ]
stopifnot(identical(colnames(P), alliances))
x <- as.matrix(unc)[ rownames(P), ]
k <- first(P)
kk <- function (i) P[ cbind(1:nrow(P), k[ , i ]) ]
C <- classes(P)
z <- compare(x)

#	species that contribute most to the first suggestion
b <- sapply(coef(forest.model(model), s = min(forest.model(model)$lambda)),
	function (x) as.vector(x)[ -1 ])
dimnames(b) <- list(colnames(M), alliances)
b <- b - rowMeans(b)
taxon <- setNames(X$taxon, make.names(X$taxon))
taxon <- taxon[ !duplicated(names(taxon)) ]
decisive <- sapply(1:nrow(P), function (i) {
	j <- intersect(colnames(x)[ x[ i, ] > 0 ], colnames(M))
	w <- x[ i, j ] * b[ j, k[ i, 1 ] ]
	w <- tapply(w, taxon[ sub("@.*$", "", j) ], sum)
	w <- sort(w[ w > 0 ], decreasing = TRUE)
	paste(head(names(w), 5), collapse = ", ")
})

r <- Y[ match(rownames(P), Y$plot), ]
r <- data.frame(r[ c("dataset", "plot", "location", "date", "observer", "species", "association") ],
	alliance.code = alliances[ k[ , 1 ] ],
	alliance = name[ alliances[ k[ , 1 ] ] ],
	probability = round(kk(1), 2),
	level = level(kk(1)),
	class.code = colnames(C)[ max.col(C, ties.method = "first") ],
	class.probability = round(apply(C, 1, max), 2),
	atypical = ifelse(atypical(z), "yes", ""),
	alliance.code.2 = alliances[ k[ , 2 ] ],
	probability.2 = round(kk(2), 2),
	alliance.code.3 = alliances[ k[ , 3 ] ],
	probability.3 = round(kk(3), 2),
	decisive.species = decisive,
	similar.dataset = dataset[ z$similar ],
	similar.plot = z$similar,
	similar.alliance.code = as.character(known$alliance.code)[ match(z$similar, rownames(known)) ],
	#	to be filled in: yes, no or unsure, and the correct code if it is another one
	decision = "",
	correct.code = "")
r <- r[ order(-r$probability, r$dataset, r$plot), ]
table(r$level, r$atypical)

#	keep decisions of a previous run
file <- file.path(path, "mirror", "classify alliances suggestions.csv")
if (file.exists(file)) {
	old <- read.csv(file, colClasses = "character", fileEncoding = "UTF-8")
	if (all(c("decision", "correct.code") %in% names(old))) {
		i <- match(r$plot, old$plot)
		#	a decision is about a suggestion, it is void if the suggestion has changed
		same <- !is.na(i) & old$alliance.code[ i ] == r$alliance.code
		r$decision[ same ] <- old$decision[ i[ same ] ]
		#	correct codes remain valid
		r$correct.code[ !is.na(i) ] <- old$correct.code[ i[ !is.na(i) ] ]
		lost <- old$decision != "" & !old$plot %in% r$plot[ same ]
		if (any(lost))
			warning("suggestions have changed, decisions dropped for: ",
				paste(old$plot[ lost ], collapse = ", "))
	}
}

#	save to disk
write.csv(r, file, row.names = FALSE, na = "", fileEncoding = "UTF-8")
write.csv(v$by.class, file.path(path, "mirror", "classify alliances test.csv"),
	row.names = FALSE, na = "")
