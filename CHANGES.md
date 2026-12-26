CSV schema
==========

All csv files are separated with comma, encoded as UTF-8 and use LF line endings. Values containing a comma are enclosed in double quotes. The standard lists in the [vegsoup-standards](https://github.com/kardinal-eros/vegsoup-standards) repository remain separated with semicolon.

Github offers nice CSV rendering, however, only for comma separated files. Therefore, all files separated with semicolon were changed to comma and the *R* scripts (`MakeVegsoup.R`, `linktaxa.R` and `vegit.R`) were adapted accordingly.

The only exception is `./strauch2010/Strauch2010SupplementTabT16-19-20-21Locations.csv`, which is separated with tabs.


Interpreted taxa from literature
================================

Vascular plants
---------------

Pre 2000 determinations of *Nigritella nigra* for Salzburg (Austria) are likely to belong to *N. rhelicanii* (P. Pilsl)

> ./isda1989
> ./erschbamer1992

A single observation of *Medicago minima* belongs to *M. lupulina* (P. Pilsl)

> ./eckkrammer2003


Abbreviations
=============

Vascular plants
---------------

replace `fest rubr` with `fest rubr slat` and delete from reference list

> ./eckkrammer2003
> ./hohewand dta
> ./schleißheim dta
> ./windsfeld dta

abbreviations are pure ASCII, hybrids are written without `×` and follow the same rule as other taxa

rename `acon ×plat` (*Aconitum × platanifolium*) to `acon plat`

> ./frey1995  

rename `aëth saxa` (*Aëthionema saxatile*) to `aeth saxa`

> ./amann2019  
> ./greimler1992  
> ./talus slopes dta  

rename `ajug ×hyb` (*Ajuga × hybrida (=A. genevensis × reptans)*) to `ajug hybr`

> ./golling dta  

rename `aspl ×alt` (*Asplenium × alternifolium nsubsp. alternifolium (= A. septentrionale ssp. septentrionale × A. trichomanes ssp. trichomanes)*) to `aspl alte alte`

> ./talus slopes dta  

rename `aspl ×pos` (*Asplenium × poscharskyanum (=A. adulterinum × A. viride)*) to `aspl posc`

> ./unterfelben dta  

rename `cirs ×och` (*Cirsium × ochroleucum (=C. erisithales × palustre)*) to `cirs ochr`

> ./stadl-paura dta  

rename `drab ×stu` (*Draba × sturii*) to `drab stur`

> ./petrik2005  

rename `dros ×obo` (*Drosera × obovata (=D. anglica × rotundifolia)*) to `dros obov`

> ./überling dta  

rename `prun ×emi` (*Prunus × eminens*) to `prun emin`

> ./chytry1996  

rename `quer ×ros` (*Quercus × rosacea*) to `quer rosa`

> ./ibmer moos dta  
> ./kapuzinerberg dta  
> ./staufen dta  

rename `rhod ×int` (*Rhododendron × intermedium (=R. ferrugineum × hirsutum)*) to `rhod inte`

> ./gernkogel dta  
> ./hagengebirge dta  
> ./windsfeld dta  

rename `romu luri` (*Romuljaria lurida*, misspelled) to `romj luri` (*Romjularia lurida*)

> ./petrik2005  

rename `sali ×vau` (*Salix × vaudensis (=S. cinerea × myrsinifolia)*) to `sali vaud`

> ./rinnkogel dta  
> ./tschirgant dta  

rename `sile ×ham` (*Silene × hampeana*) to `sile hamp`

> ./chytry1995  

rename `tili ×vul` (*Tilia × vulgaris (=T. cordata × platyphyllos)*) to `tili vulg`

> ./bad ischl dta  
> ./gaisberg dta  
> ./hohewand dta  
> ./kapuzinerberg dta  
> ./luegpalfen dta  
> ./mondsee dta  
> ./mönchsberg dta  
> ./petersberg dta  
> ./rinnkogel dta  
> ./schwarzer berg dta  
> ./staufen dta  
> ./steyr and ennstal dta  
> ./talus slopes dta  
> ./taugl-au dta  
> ./traunsee dta  
> ./wolfgangsee dta  

rename `viol ×bav` (*Viola × bavarica (=V. reichenbachiana × riviniana)*) to `viol bava`

> ./gaissau dta  
> ./stadl-paura dta  
> ./staufen dta  
> ./strauch1992  
> ./strauch2010  

rename `viol ×sca` (*Viola × scabra (=V. hirta × odorata)*) to `viol scab`

> ./chytry1995  

rename `viol ×umbr` (*Viola × umbrosa (=V. collina × hirta)*) to `viol umbr`

> ./schwarzer berg dta  

renamed as well, not used in any data set

> `acon ×cam` (*Aconitum × cammarum*) to `acon camm`  
> `aspl ×alt heuf` (*Asplenium × alternifolium nsubsp. heufleri (= A. septentrionale ssp. septentrionale × A. trichomanes ssp. quadrivalens)*) to `aspl alte heuf`  
> `aspl ×adu` (*Asplenium × adulteriniforme (=A. trichomanes ssp. inexpectans × A. viride)*) to `aspl adul orme`  
> `aspl ×pro` (*Asplenium × protoadulterinum (=A. trichomanes ssp. trichomanes × A. viride)*) to `aspl prot`  
> `aspl ×bav` (*Asplenium × bavaricum (=A. trichomanes ssp. quadrivalens × A. viride)*) to `aspl bava`  
> `aspl ×tri` (*Asplenium × trichomaniforme (=A. adulterinum × A. trichomanes s.lat.)*) to `aspl tric`  
> `care ×cok` (*Carex × cokae (=C. elata × nigra)*) to `care coka`  
> `care ×xan` (*Carex × xanthocarpa (=C. hostiana × flava)*) to `care xant`  
> `care ×leu` (*Carex × leutzii (=C. hostiana × lepidocarpa)*) to `care leut`  
> `care ×ful` (*Carex × fulva (=C. demissa × hostiana)*) to `care fulv`  
> `dryo ×ulig` (*Dryopteris × uliginosa (=D. carthusiana × cristata)*) to `dryo ulig`  
> `junc ×mon` (*Juncus arcticus × filiformis = J. × montelii*) to `junc mont`  
> `narc poët` (*Narcissus poëticus s.str.*) to `narc poet`  
> `prim ×med` (*Primula × media (=P. veris × elatior)*) to `prim medi`  
> `prim ×dig` (*Primula × digenea (=P. elatior × vulgaris)*) to `prim dige`  
> `prim ×bre` (*Primula × brevistyla (=P. veris × vulgaris)*) to `prim brev`  
> `prun ×spu` (*Prunella × spuria (=P. grandiflora × vulgaris)*) to `prun spur`  
> `sali appe ×wal` (*Salix appendiculata × waldsteiniana*) to `sali appe wald`  
> `symp ×upl` (*Symphytum × uplandicum (=S. asperum × officinale)*) to `symp upla`  
> `vibu ×bod` (*Viburnum × bodnantense (=V. farreri × grandiflorum)*) to `vibu bodn`  
> `viol ×adu` (*Viola × adulterina (=V. alba × hirta)*) to `viol adul`  
> `viol ×bur` (*Viola × burnatii (=V. rupestris × riviniana)*) to `viol burn`  
> `viol ×wit` (*Viola × wittrockiana*) to `viol witt`  

rename `luzu camp agg.` (*Luzula campestris agg.*) to `luzu camp aggr`

> ./chytry1995  

rename `aren sep aggr` (*Arenaria serpyllifolia agg.*) to `aren serp aggr`

> ./chytry1996  

rename `arte eri` (*Artemisia eriantha*) to `arte eria`

> ./petrik2005  

rename `stip dasi` (*Stipa dasyphylla*) to `stip dasy`

> ./chytry1995  
> ./chytry1996  

rename `urti dioc slat` (*Urtica dioica s.lat.*) to `urti dioi slat`

> ./chytry1995  
> ./chytry1996  
> ./chytry1997  
> ./hauser kaibling dta  
> ./monte negro dta  

rename `vivi crac inca` (*Vicia cracca ssp. incana*) to `vici crac inca`

> ./frey1995  

replace `fest prat appe` (*Festuca appenina*) with `fest apen` (*Festuca apennina*) and delete from reference list

> ./berchtesgaden dta  

rename `circ lute` (*Circaea lutetiana*) to `circ lute lute` (*Circaea lutetiana ssp. lutetiana*)

> ./monte negro dta  


Lichens
-------

rename `clad rang` (*Cladonia rangiferina*) to `clad rang rina` because of addition of *Cladonia rangiformis* with abbreviation `clad rang rmis`

> ./windsfeld dta  
> ./hauser kaibling dta  
> ./hagengebirge dta  
> ./gernkogel dta  
> ./erschbamer1992  
> ./dachstein dta  
> ./bockhart dta  
> ./aineck dta  

rename `phys musc musci` (*Physconia muscigena var. muscigena*) to `phys musc musc`

> ./petrik2005  
> ./windsfeld dta  

rename `phys cia spec ies` (*Physcia sp.*) to `phys spec ies`

> ./chytry1996  

rename `cete cetr` (*Cetrelia cetrarioides*) to `cetr cetr`

> ./tauglboden lichen dta  

rename `sqam lama` (*Squamarina lamarckii*) to `squa lama`

> ./klammstein dta  

Bryopyhtes
----------

there are two homonymous instances, `bryo unde` and `unde bryu`, keep only one

> ./hüttschlag dta
> ./wolfgangsee dta

there are two homonymous instances in standard list for *Polypodium vulgare*

> `poly vule` Polypodium vulgare  
> `poly vulg` Polypodium vulgare s.str.

instances with `euph dulc` should be replaced with `euph dulc dulc` 

there are two homonymous instances in standard list for *Hypnum cupressiforme*

instances with `hypn cupr` should be replaced with `hypn cupr slat`

*Barbula reflexa* and *Barbula rigidula* are not valid taxa.


> ./* many data sets 

rename `blep trich` (*Blepharostoma trichophyllum*) to `blep tric`

> ./eberl2009  

rename `para pomi` (*Bartramia pomiformis*) to `bart pomi`

> ./chytry1995  
> ./chytry1996  

rename `mniu stell` (*Mnium stellare*) to `mniu stel`

> ./chytry1995  

rename `anas mini` (*Anastrophyllum minutum*) to `anas minu`

> ./eberl2009  

rename `enca rhat` (*Encalypta rhaptocarpa*) to `enca rhap`

> ./petrik2005  

rename `hynu cupr subj` (*Hypnum cupressiforme var. subjulaceum*) to `hypn cupr subj`

> ./windsfeld dta  

rename `lopc hete` (*Lophocolea heterophylla*) to `loph hete`

> ./chytry1995  

rename *Anomodon attenuatus* to *Pseudanomodon attenuatus* (`anom atte`)

> ./chytry1995  
> ./chytry1996  

rename *Barbula crocea* to *Hydrogonium croceum* (`barb croc`)

> ./eckkrammer2003  

rename *Brachythecium populeum* to *Sciuro-hypnum populeum* (`brac popu`)

> ./chytry1995  

rename *Campylium calcareum* to *Campylophyllopsis calcarea* (`camp calc`)

> ./hörandl1991  

rename *Campylium halleri* to *Campylophyllum halleri* (`camp hall`)

> ./eckkrammer2003  

rename *Desmatodon cernuus* to *Tortula cernua* (`desm cern`)

> ./eckkrammer2003  

rename *Desmatodon latifolius var. latifolius* to *Tortula hoppeana* (`desm lati lati`)

> ./gruber2006  

rename *Dichodontium palustre* to *Diobelonella palustris* (`dich palu`)

> ./dullnig1989  

rename *Dicranoweisia crispula* to *Hymenoloma crispulum* (`dicr cris`)

> ./dullnig1989  

rename *Ditrichum flexicaule* to *Flexitrichum flexicaule* (`ditr flex`)

> ./chytry1996  
> ./dullnig1989  
> ./eckkrammer2003  
> ./greimler1992  
> ./greimler1997  
> ./hörandl1991  
> ./petrik2005  

rename *Hylocomium pyrenaicum* to *Hylocomiastrum pyrenaicum* (`hylo pyre`)

> ./gruber2006  

rename *Hypnum callichroum* to *Stereodon callichrous* (`hypn call`)

> ./eckkrammer2003  

rename *Hypnum lindbergii* to *Calliergonella lindbergii* (`hypn lind`)

> ./dullnig1989  

rename *Hypnum pallescens s.lat.* to *Jochenia pallescens s.lat.* (`hypn pall slat`)

> ./chytry1995  

rename *Hypnum procerrimum* to *Pseudostereodon procerrimus* (`hypn proc`)

> ./greimler1997  
> ./petrik2005  

rename *Hypnum revolutum* to *Roaldia revoluta* (`hypn revo`)

> ./hörandl1991  
> ./petrik2005  

rename *Hypnum vaucheri* to *Buckia vaucheri* (`hypn vauc`)

> ./hörandl1991  

rename *Jungermannia hyalina* to *Solenostoma hyalinum* (`jung hyal`)

> ./dullnig1989  

rename *Jungermannia leiantha* to *Liochlaena lanceolata* (`jung leia`)

> ./eckkrammer2003  

rename *Jungermannia obovata* to *Solenostoma obovatum* (`jung obov`)

> ./dullnig1989  

rename *Kiaeria starkei* to *Arctoa starkei* (`kiae star`)

> ./dullnig1989  

rename *Lophozia excisa* to *Lophoziopsis excisa* (`loph exci`)

> ./dullnig1989  

rename *Lophozia obtusa* to *Obtusifolium obtusum* (`loph obtu`)

> ./dullnig1989  

rename *Neckera crispa* to *Exsertotheca crispa* (`neck cris`)

> ./eckkrammer2003  
> ./faber1936  
> ./greimler1992  

rename *Oxymitria incrassata* to *Oxymitra incrassata* (`oxym incr`)

> ./chytry1996  

rename *Palustriella commutata var. falcata* to *Palustriella falcata* (`palu comm falc`)

> ./dullnig1989  
> ./wittmann2007  

rename *Plagiobryum demissum* to *Bryum demissum* (`plag demi`)

> ./petrik2005  

rename *Plagiothecium laetum var. secundum* to *Plagiothecium curvifolium* (`plag laet secu`)

> ./chytry1996  

rename *Plagiothecium ruthei* to *Plagiothecium denticulatum var. undulatum* (`plag ruth`)

> ./dullnig1989  

rename *Platyhypnidium riparioides* to *Rhynchostegium riparioides* (`plat ripa`)

> ./dullnig1989  

rename *Pleurochaete squarrosa* to *Tortella squarrosa* (`pleu squa`)

> ./chytry1996  

rename *Polytrichum alpinum* to *Polytrichastrum alpinum* (`poly alpi`)

> ./dullnig1989  
> ./franz2000  
> ./greimler1997  
> ./petrik2005  
> ./pils1994  

rename *Polytrichum sexangulare* to *Polytrichastrum sexangulare* (`poly sexa`)

> ./gruber2006  

rename *Preissia quadrata* to *Marchantia quadrata* (`prei quad`)

> ./chytry1996  
> ./dullnig1989  
> ./eckkrammer2003  

rename *Pseudoleskea incurvata* to *Lescuraea incurvata* (`pseu incu`)

> ./eggensberger1994  

rename *Rhytidiadelphus triquetrus* to *Hylocomiadelphus triquetrus* (`rhyt triq`)

> ./chytry1995  
> ./chytry1996  
> ./eckkrammer2003  
> ./faber1936  
> ./fischer1998  
> ./medicus2010  
> ./zimmermann2019  

rename *Scleropodium purum* to *Pseudoscleropodium purum* (`scle puru`)

> ./chytry1996  
> ./eckkrammer2003  
> ./faber1936  
> ./medicus2010  
> ./zimmermann2019  

rename *Warnstorfia exannulata* to *Sarmentypnum exannulatum* (`warn exan`)

> ./dullnig1989  

rename *Warnstorfia sarmentosa* to *Sarmentypnum sarmentosum* (`warn sarm`)

> ./dullnig1989  

rename `barb rigi` (*Barbula rigidula*) to `didy rigi` (*Didymodon rigidulus*)

> ./morton1947  
> ./morton1950  

rename `palu comm sulc` (*Palustriella commutata var. sulcata*) to `palu comm falc` (*Palustriella falcata*)

> ./windsfeld dta  
