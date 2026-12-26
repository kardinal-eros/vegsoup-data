About this data set
===================

**Lichen relevés from rock, bark, wood, soil and mosses in the Salzkammergut (Austria), recorded by Barbara Antesberger from 2001 to 2005 (unpublished).**

The data set has 756 plots and 273 taxa from 18 areas around Lake Wolfgang (Wolfgangsee), Lake Fuschl (Fuschlsee) and the surrounding mountains, between 480 and 1782 m a.s.l.

There are no coordinates. `vegsoup` needs some and fills in random placeholders when the object is built, so do not use the coordinates of the object `sgl`.

The files were derived from an original table (MS Access and Excel) with German headings and lookup tables for the abbreviations. The original table has 761 rows. Five plot numbers (98, 174, 311, 318 and 599) occur twice there, one row of each is used.

Description of data files
=========================

File `sites wide.csv`: (,-separated, UTF-8) contains one row per plot.

+ `plot`: unique plot identifier, area code in lower case and number of the original table
+ `cov`: total cover in percent
+ `plsx`: width of the plot in cm
+ `plsy`: vertical dimension of the plot in cm, along the trunk or towards the sky. It is not always the length of the plot (see open questions).
+ `expo`: aspect, `F` is flat or without aspect in the original table
+ `slope`: slope in degrees
+ `stone.type`: type of stone, see below
+ `date`: date of record (ISO-date, yyyy-mm-dd)
+ `elevation`: elevation in m a.s.l.
+ `alliance.code`, `alliance`: EuroVegChecklist alliance, `UNC` (unclassified) for all plots so far
+ `relief`: landform, see below
+ `vegetation`: surrounding vegetation, see below
+ `substrate`: substrate or tree species, see below
+ `tree.diameter`: diameter of the trunk or twig in cm, `0` if there is no tree
+ `tree.twig`: `tree` (trunk or wood), `twig` or `other` (rock, soil and other)
+ `bark`: condition of the bark, see below
+ `plot.elevation`: height of the plot above ground in cm, `0` also if there is no entry in the original table
+ `pl.meta`: `length` if the original table gives a length instead of a position, else `standard`
+ `location`: code of the area, see below

File `species.csv`: (,-separated, UTF-8) contains the species of the plots.

+ `plot`: unique plot identifier
+ `abbr`: abbreviation of the taxon, see `taxonomy.csv`
+ `layer`: always `kl`
+ `cov`: cover in percent, `x` in the original table is `1`. The entry *Moose* (mosses) of the original table is left out.
+ `history`: not used

File `taxonomy.csv`: (,-separated, UTF-8) contains `abbr`, `taxon` and `taxon.authority`. The taxonomy is specific to this data set.

Abbreviations
=============

`location`

| Code | Area | Code | Area |
|:--|:--|:--|:--|
| BL | Bleckwand | PO | Postalmgebiet |
| BR | Brennwaldschacht | RE | Rettenkogel |
| EI | Eibensee | SC | Schafberggebiet |
| FA | Falkenstein | SG | Sankt Gilgen Ort |
| FU | Fuschlsee | ST | Steinklüfte |
| FÜ | Fürbergweg | SU | Sankt Gilgen Umgebung |
| GA | Gschwand | WB | Weißenbach |
| KR | Krottensee | ZI | Zinkenbach |
| LU | Lueg | ZW | Zwölferhorngebiet |

`stone.type`

| Code | Original label | Meaning |
|:--|:--|:--|
| LS | loser Stein | loose stone |
| EF | einzelner Fels | single rock |
| FW | Felswand | rock face |
| KS | (no entry) | no stone |

`relief`

| Code | Original label | Meaning |
|:--|:--|:--|
| H | Steilhang | steep slope |
| F | Flachhang | gentle slope |
| G | Gipfelbereich, Kamm, Kuppe | summit, ridge, hilltop |
| M | Mulde | hollow |
| T | Talterrasse | valley terrace |
| B | Talboden | valley floor |
| S | Schlucht | gorge |
| E | Ebene | plain |

`vegetation`

| Code | Original label | Meaning |
|:--|:--|:--|
| VF | freistehender Baum (`frei` in the original table) | solitary tree |
| BG | Baumgruppe | group of trees |
| UG | Ufergehölz | riparian woodland |
| LW, LW1 | Laubwald, Laubwald-Waldrand | broad-leaved forest, its edge |
| MW, MW1 | Mischwald, Mischwald-Waldrand | mixed forest, its edge |
| NW, NW1 | Nadelwald, Nadelwald-Waldrand | coniferous forest, its edge |
| WE | Weide | pasture |
| WI | Wiese | meadow |
| RU | Ruderalflora | ruderal vegetation |

`substrate`

| Code | Meaning |
|:--|:--|
| cal | limestone, schist |
| xyl | (decaying) wood |
| mö | walls and other artificial substrates |
| ter-cal | soil over limestone |
| ter-sil | soil over silicate or raw humus over limestone |
| ter-xyl | combination of `ter` (terricolous, on soil) and `xyl` (lignicolous, on wood) |
| bry-cal | saxicolous mosses over limestone |
| Aa | *Abies alba* |
| Ag | *Alnus glutinosa* |
| Ah | *Aesculus hippocastanum* |
| Ai | *Alnus incana* (1) |
| Al | *Acer platanoides* |
| As | *Acer pseudoplatanus* |
| Bp | *Betula pendula* |
| Cb | *Carpinus betulus* |
| Fg | *Fagus sylvatica* |
| Fr | tree species, probably *Fraxinus excelsior* (2) |
| Fs | *Fagus sylvatica* (1) |
| Fx | *Fraxinus excelsior* |
| Ld | *Larix decidua* |
| Lg | tree species, name not known |
| Ms | *Malus* spec. |
| Pa | *Prunus avium* |
| Pb | tree species, name not known |
| Pd | *Prunus domestica* |
| Pi | *Picea abies* |
| Pp | *Populus* spec. |
| Ps | *Pinus sylvestris* |
| Py | *Pyrus* spec. |
| Qs | *Quercus* spec. |
| Sc | *Sorbus aucuparia* |
| Sn | *Sambucus nigra* |
| Sx | *Salix* spec. |
| Ts | *Tilia* spec. |
| Ug | *Ulmus glabra* |

(1) not in the lookup table, explained by Roland Kaiser

(2) not in the lookup table, inferred from the code only

`bark` (two letters are a combination, e.g. `mb`)

| Code | Original label | Meaning |
|:--|:--|:--|
| g | glatt | smooth |
| a | abblätternd | peeling |
| f | flachrissig, -0,5 cm | shallow fissures, up to 0.5 cm |
| m | mittelrissig, 0,5-2 cm | medium fissures, 0.5 to 2 cm |
| t | tiefrissig, >2 cm | deep fissures, more than 2 cm |
| b | bemoost | covered with mosses |
| v | vermorschend | decaying |
| k | (no entry) | no bark |

Corrections
===========

In December 2026 `sites wide.csv` was compared with the original table:

+ Aspect was overwritten with `P` in the plots 58-85, 100-201 and 389-574. It was restored in 246 plots, and slope in 56 of them. The other 69 plots have no aspect in the original table and are `F`.
+ Aspect is `NA` in fu296, sc610 and st278. The original table has `30` and `0`.
+ Total cover is `NA` in fu328. The original table has `230`.
+ Stone type of fü012 is `FW` and not `KS`.
+ The column `stones` was renamed to `stone.type`, and dates were changed to ISO format.

Open questions
==============

+ `plsy` seems to be used in two ways. The original field is *Aufnahmefläche, bis über dem Boden*, next to *Aufnahmefläche, Höhe* (`plot.elevation`). In many plots `plsy` can only be the height of the lower edge above ground, e.g. `0` in 27 plots, or `250` with `plot.elevation` = `300` in sg100 to sg103. The vertical length would then be `plot.elevation` minus `plsy`. In other plots it equals `plsx` (e.g. 30 x 30) and may be the length itself. The values are unchanged.
+ The tree species `Lg` (st282, st283) and `Pb` (br758) are not known, `Fr` (br718) is not confirmed.
