TODO
====

Implausible elevations
----------------------

The values are unchanged in the data.

> ./starzengruber1979

`Starzengruber1979:Tab1:052` (running number 52, Sauwald) has 100 m, all other relevés from the Sauwald have 300 m or more. Check row *Meereshöhe*, column 52, in `Starzengruber1979Tab1.pdf` (stored with Git LFS, run `git lfs pull` first).

> ./javakheti dta

`jk:bb06` has 0 m. `bb05`, about one meter away, has 1823 m, and the SRTM elevation model gives 1822 m. Check the field notes, otherwise use 1823 m.
