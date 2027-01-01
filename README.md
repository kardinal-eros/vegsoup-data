Overview of the vegsoup-data repository
=======================================

A repository of plant species co-occurrence data (vegetation data, phytosociological relevés).

***This is our vegetation database (spatially and temporally explicit species co-occurrence data). Essentially, it serves as an incubator for collecting data on vegetation plots. Currently, the repository contains a number of unpublished data sets, as well as computerized data taken from the literature.***

The condensed data sets in the folder [mirror](mirror) contain 9,185 relevés (as of January 2027):

- 4,407 genuine relevés were observed by R. Kaiser and/or T. Eberl.
- 2,812 relevés originate from literature sources and other authors and were digitized by R. Kaiser.
- 330 relevés are repetitions of 2019 by L. Bofinger in [berchtesgaden dta](berchtesgaden%20dta).
- 1,636 relevés are provided by M. Staudinger.

The first three groups involve 2,800 taxa and the last 1,311 taxa (including bryophytes and lichens). Data sets that use their own taxonomy, e.g. lichens or data from other parts of the world, and unfinished data sets are not included in these numbers.

Up to now, R. Kaiser, M. Staudinger, and T. Eberl are the main contributors. You are welcome to join the project!

The BibTeX file `references.bib` that is contained in each project folder gives the intellectual property rights for a particular data set (see also section *Licence*). The *URL* field provides a link to a PDF file in case of a literature source.

![](README.png)

Directory Structure
-------------------

Each project is located in a separate folder, currently there are 250 of them. Folder names may contain blanks and non-ASCII characters.

- [adnet dta](adnet%20dta), [überling dta](%C3%BCberling%20dta): Folders ending with *dta* are mostly named after a toponym.
- [aichinger1933](aichinger1933), [wittmann2007](wittmann2007): Data taken from the literature is named after the first author and year of publication.
- [mirror](mirror): Condensed objects containing all compatible data sets.

A project folder usually contains these files:

- `species.csv` species and their cover in the plots
- `sites wide.csv` attributes of the plots, one row per plot
- `references.bib` bibliographic information
- `MakeVegsoup.R` script to build the *R* object from these files
- `*.rda` the resulting *R* object
- `transcript.txt` printed table of the data set

How to access and use the data sets
-----------------------------------

Data sets containing a `*.rda` file (217 of 250) are ready to be used with the [**vegsoup** *R*-package](https://github.com/kardinal-eros/vegsoup). All objects were built with version 0.3-0 of the package, and this or a later version is needed to use them. To install the package from within *R*, type:

```R
# if needed
install.packages("devtools")

library(devtools)

install_github("kardinal-eros/vegsoup/pkg")
```

To load a data set into an *R* session, you may either download a particular `*.rda` file and load it into your *R* session (navigate to the respective `*.rda` file on GitHub and click on *Download raw file*), or load the data directly from inside an *R* session:

```R
library(vegsoup)

URL <- paste0(
	"https://raw.githubusercontent.com/",  # access to raw files
	"kardinal-eros/vegsoup-data/master/",  # this repository
	"barmstein%20dta/bs.rda"               # folder and *.rda file
)
load(url(URL))

bs
```

Since version 0.3-0 of **vegsoup** the locations of plots are stored together with the sites data as an object of class `sf` (package [**sf**](https://r-spatial.github.io/sf/)). Use `sites(bs)` to get the sites data as a `data.frame`, `coordinates(bs)` to get the coordinates and `as.sf(bs)` to get both. Objects that were downloaded before December 2026 can be converted with `updateVegsoup()`.

The condensed objects are contained in the folder [mirror](mirror). `mirror.rda` contains the finished data sets linked to the standard list and `mirror turboveg.rda` those using the taxonomy of Turboveg (see below). The locations and attributes of the plots are also available as GeoPackage (`mirror.gpkg` and `mirror turboveg.gpkg`). The [README](mirror/README.md) in this folder lists the references of the data sets in `mirror.rda`. `translate turboveg.csv` translates the Turboveg taxa of the data sets by M. Staudinger to the standard list.

Licence
-------

<a rel="license" href="https://creativecommons.org/licenses/by-nc-sa/4.0/"><img alt="Creative Commons licence" style="border-width:0" src="https://i.creativecommons.org/l/by-nc-sa/4.0/88x31.png" /></a><br />This work is licensed under a Creative Commons licence <a rel="license" href="https://creativecommons.org/licenses/by-nc-sa/4.0/">Attribution - NonCommercial - ShareAlike 4.0 International</a>.

We ask you to contact the [maintainer](https://github.com/kardinal-eros) if you plan to use any data from this repository in a publication that is marked as *unpublished*. See the `@unpublished` tag in the `references.bib` file.

Species designation and taxonomic concepts
------------------------------------------

Most data sets link to a [standard list](https://github.com/kardinal-eros/vegsoup-standards/tree/master/austrian%20standard%20list%202008) or use the *Austrian* setup of the [Turboveg data base system](https://www.synbiosys.alterra.nl/turboveg/). A few data sets, e.g. [crete dta](crete%20dta) and [salzkammergut lichen dta](salzkammergut%20lichen%20dta), come with their own `taxonomy.csv`.

Notes about computerization of literature data
------------------------------------------

Any project developed from a published source can be seamlessly built using OCR transcripts. First, we supply PDF files of the (table) sources along with their OCR transcripts. This way, it is possible to scrutinize all steps involved in digitizing the data. All data manipulation steps are documented within a *Make* file (`MakeVegsoup.R`). Concerning the interpretation of taxonomic concepts, a table is supplied that translates the taxa in the publication to a reference list (see the `translate*.csv` files). The *URL* tag in the `references.bib` file provides a (stable) link to a full PDF version of the publication – not just the tables and related material used for OCR. A scanned version of the document is stored with the project if no free PDF version is available.

Bibliographic information
-------------------------

Each project folder contains a `references.bib` file that contains bibliographic information related to a data set. Creating and maintaining bibliographic information for the whole repository is easy using the efficient BibTeX format and its readable syntax.

Sampling protocol and data standards
====================================

This is a brief summary of the sampling protocol applied by R. Kaiser & T. Eberl and the descriptive attributes collected with each sampling unit (plot or relevé) as available in the **vegsoup-data** repository. Of course, this does not apply to data sets taken from the literature.

Sampling procedure
------------------

Different sampling procedures are applied depending on the scope of a particular project.

- *Landscape Sampling* uses area stratification. That means a survey area is divided into strata (forest, meadow, mire, etc.), and samples within a stratum are replicated depending on the areal extent of the stratum. We always aim to sample all vegetation types in a given survey area that are discernible in the field. The size of the surveyed landscape is typically in the range of 5 to 50 hectares.

- In *Type Specific Sampling*, we search a possibly large survey area for a specific vegetation type (e.g. ravine forest or rock shrubbery).

- In *Species Specific Sampling* we sample the vegetation where a particular (rare) species occurs.

- In *Rapid Biodiversity Sampling* we collect instances of (all) vegetation types in an area as we walk (straight) through the landscape. In this way, we typically do not collect area-dependent replicates.

- *Rock Vegetation Sampling* is performed by using mountaineering equipment (rope and climbing harness), occasionally free-climbing. Rock vegetation or forest of steep slopes is sampled using a rope along a vertical transect. Usually, 3 to 4 plots are sampled along a 100 m long rope. The first plot is typically sampled just below the belay point. The last relevé is taken at the end of the rope. Depending on how long the rappelling (abseiling) needs to be, non-overlapping plots are taken along this line, with gaps between sampling units of at least half the plot size applied.

- *Systematic sampling* is performed using a rectangular grid or along a transect (measuring tape). We do not give much consideration to homogeneity or other subjective criteria concerning a sample plot, and sampling locations are typically randomly selected. In the case of rock vegetation, the vertical transect's location is constrained by a suitable belay point that can be reached with reasonable effort. Additionally, the danger of falling rocks is significant. Therefore, the vegetation sampled in this context cannot be subjectively selected, and sampling can be considered random.


Estimation scales
-----------------

We typically apply the 9-point modification of the classical 7-point Braun-Blanquet by Barkman et al. (1964). See Peet & Roberts (2013) for details.

Plot sizes
----------

We use strictly equal-sized plots with edge lengths that are powers of 2 (e.g. 1 × 1, 2 × 2, 4 × 4, 8 × 8, 16 × 16). Grasslands (including alpine vegetation and tundra), marshes, fens and mires are sampled using 16 m² plots (4 m × 4 m); scrubs and rock shrubbery use 64 m² plots (8 m × 8 m) and woodlands are sampled within plots of 256 m² (16 m × 16 m). Spring vegetation is sampled using small plots of size 1 m² (1 m × 1 m).

Whenever possible, we use square plots. We record both edge lengths of the plot instead of noting the plot area. The shape of non-square plots can then be estimated by dividing *edge max* by *edge min*. In some rare cases (e.g. forests on rock cliffs), it is necessary to switch to elongated plot forms (e.g. 10 × 26 m ≈ 256 m² instead of 16 × 16 m).

Detailed forest surveys use circular plots with a radius of 11 m (ca. 380 m²).

CSV files
---------

All CSV files are separated with comma, encoded as UTF-8 and use LF line endings. Values containing a comma are enclosed in double quotes. The standard lists in the [vegsoup-standards](https://github.com/kardinal-eros/vegsoup-standards) repository remain separated with semicolon.

Attributes of the sampling units (relevés) that are recorded in the field
------------------------------------------------------------------------

Principal standards of the phytosociological relevé follow the notation of Mucina et al. (2000).

**Data on field record**

> `plot` designation of sample plot (relevé)  
> `date` date of sampling (ISO 8601, yyyy-mm-dd)  
> `observer` name(s) of the author(s) of the relevé  
> `alliance.code` code of the alliance in the EuroVegChecklist version 4 (EVC code, e.g. `MOL-01A`)  
> `alliance` provisional classification into an alliance, name with author citation as in EuroVegChecklist version 4 (e.g. `Arrhenatherion elatioris Koch 1926`)  
> `suballiance` optional  
> `association` optional  
> `plsx` edge length of plot in meters, parallel to the hillside  
> `plsy` edge length of plot in meters, orthogonal to the hillside  
> `plrad` radius of a circular plot in meters  

Alliance names and codes follow the EuroVegChecklist version 4 ([FloraVeg.EU](https://floraveg.eu/download/)). The alliances occurring in Austria are listed in [`evc1 alliances austria.csv`](https://github.com/kardinal-eros/vegsoup-standards/tree/master/vegetation%20of%20europe) of the vegsoup-standards repository. Both columns are taken from there (`evc.code` and `alliance.author`). Lower ranks are not used in `alliance`, suballiances are given in `suballiance`. Plots that are not classified have the code `UNC` and the name `unclassified`. Data sets without `sites wide.csv` keep alliances assigned later in `alliances.csv`, which is joined by plot name in `MakeVegsoup.R`.

**Geographic data**  

> `location` locality, topographic name  
> `expo` exposition, aspect (N, NNE, NE, ENE, E, ESE, SE, SSE, S, SSW, SW, WSW, W, WNW, NW, NNW, and F for flat)  
> `slope` slope, inclination in degrees  

Other fields, such as country, province (district), the nearest village, and altitude, can be obtained with the `reverseGeocode` function.

**Geographic coordinates**  

> `latitude` coordinate of latitude in decimal degrees (decimal is ».«) based on the WGS 1984 ellipsoid (EPSG:4326), a minus sign or a trailing letter »S« means south and a trailing letter »N« north of the equator (e.g. 12.345678S or -12.345678)  
> `longitude` coordinate of longitude, a minus sign or a trailing letter »W« means west and a trailing letter »E« east of the Greenwich meridian (e.g. 87.654321W or -87.654321)  
> `accuracy` coordinate uncertainty (precision) in meters  
> `elevation` elevation in meters above sea level; if not recorded in the field, taken from a digital elevation model of Austria with a resolution of 10 m

**Data on vegetation**  

We supply the stratum/layer notation as defined in Mucina et al. (2000) (E₀, E₁, E₂, E₃)

*Layers of species*, column `layer` in the `species.csv` files, from top to bottom

> `tl` tree layer (***E₃***), if divided `tl1` canopy (***E₃ γ***), `tl2` sub-canopy (***E₃ β***) and `tl3` lower tree layer (***E₃ α***)  
> `sl` shrub layer (***E₂***), if divided `sl1` upper (***E₂ β***) and `sl2` lower shrub layer (***E₂ α***)  
> `cl` crop layer (arable fields)  
> `hl` herb layer (***E₁***)  
> `fl` field layer, weeds below the crop layer (arable fields)  
> `ml` moss or cryptogam layer (***E₀***, or ***E₀m*** if lichens are separated)  
> `ll` lichen layer (***E₀l***), if separated from `ml`  

The data sets that contain only lichens of bark and rock have a single layer (`el` or `kl`). Package **vegsoup** orders layers accordingly since version 0.3-23.

*Cover of vegetation*

> `cov` total cover, total projection of standing vegetation  


*Cover of tree layer* in % (***E₃***)

> `tcov` cover of *tree* layer (***E₃***)  
> `t1cov` cover of *canopy* layer (***E₃ γ***)  
> `t2cov` cover of *sub-canopy* layer (***E₃ β***)  
> `t3cov` cover of *lower tree* layer (***E₃ α***)  

*Cover of shrub layer* in % (***E₂***)

> `scov` cover of *shrub* layer (***E₂***)  
> `s1cov` cover of *upper shrub* layer (***E₂ β***)  
> `s2cov` cover of *lower shrub* layer (***E₂ α***)  


*Cover of herb layer* in % (***E₁***)

> `hcov` cover of *herb* layer (***E₁***)  

We don't estimate the cover of any sub-strata in the terrestrial herb layer (upper, middle and lower herb layer ***E₁ α***, ***E₁ β***, and ***E₁ γ***, respectively), but we do so for aquatic vegetation:

> `ncov` cover of *natant plants* (***E₁n***)  
> `ucov` cover of *submerged plants* (***E₁s***)  

<!--- Cover of *emergent plants* (***E₁e***) equals `hcov` (***E₁***) -->


*Cover of cryptogam layer* in % (***E₀***)

> `mcov` cover of cryptogam layer (***E₀***)  


*Cover of non-vegetated ground* in %

> `litter` cover of litter  
> `rock` cover of rocks  
> `bare` cover of bare soil  
> `stones` cover of debris  
> `water` cover of free water  

*Height of vegetation*

*Height of tree layer* in meters, woody plants over 6 m tall or 12 cm in diameter (***E₃***)

> `htl` height of tree layer (***E₃***)  
> `htl0` height of emergent layer (***E₃ δ***), woody plants with crowns towering above the canopy layer (e.g. a tall coniferous tree overtopping the canopy of deciduous trees)  
> `htl1` height of canopy layer (***E₃ γ***)  
> `htl2` height of sub-canopy layer (***E₃ β***)  
> `htl3` height of lower tree layer (***E₃ α***)  

*Height of shrub layer* in meters, woody plants ranging 0.5 - 6 m (***E₂***)

> `hsl` height of shrub layer (***E₂***), woody plants ranging 0.5 - 6 m  

We do not distinguish a lower (***E₂ α***) and upper shrub layer (***E₂ β***)  

*Height of herb layer* in meters, non-woody phanerogams (***E₁***)

> `hhl` height of herb layer (***E₁***)  
> `hhl1` height of upper herb layer (***E₁ γ***)  
> `hhl2` height of lower herb layer (***E₁ α***)  

We don't distinguish a middle herb layer (***E₁ β***).  
Woody plants that compete with non-woody phanerogams are attributed to the herb layer (juvenile trees).  
The height of the cryptogam layer (***E₀***) is not estimated/measured.  

**Data on habitat and notes**  

> `comment` optional notes  
> `geology` type of (bed-)rock  
> `hydrology` water regime  
> `soil` type and/or texture of the soil  

References
==========

JJ Barkman, H Doing & S Segal (1964). Kritische Bemerkungen und Vorschläge zur quantitativen Vegetationsanalyse. Acta Botanica Neerlandica, 13:394–419.

M Chytrý & Z Otýpková (2003). Plot sizes used for phytosociological sampling of European vegetation. Journal of Vegetation Science, 14(4):563–570.

L Mucina, JHJ Schaminée & JS Rodwell (2000). Common data standards for recording relevés in field survey for vegetation classification. Journal of Vegetation Science, 11:769–772.

RK Peet & DW Roberts (2013). Classification of natural and semi-natural vegetation. In Vegetation Ecology (E van der Maarel & J Franklin, eds.), 2nd ed., pp. 28–70. Wiley-Blackwell.
