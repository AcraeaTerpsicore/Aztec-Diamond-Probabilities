# Test Summary

Commands executed with `/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe`:
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementProbabilityCenter[5]` → `5/16`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementProbabilityCenter[7]` → `1/4`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementProbabilityKnown[0,-2,7]` → `23/128`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementProbabilityKnown[4,-3,8]` → `35/256`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`CentralSquareHoleTilings[4]` → `200`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`CreationRate[0,1,2]` → `1/2`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementProbability[2,2,9]` → `93/256`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementRationalFunction[2,2,9][2]` → `58/9`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`SquareHoleTilings[0,0,5]` → `6400`
- `<< "src/AztecDiamond.wl"; assoc = AztecDiamond\`SquareHoleRationalFunctions[0,0,5]; {assoc["g"][1], assoc["h"][1]}` → `{8, 8}`
- `<< "src/AztecDiamond.wl"; assoc = AztecDiamond\`SquareHoleRationalFunctions[0,0,4]; {assoc["g"][1], assoc["h"][1]}` → `{4, 2}`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`SquareHoleTilings[0,0,4]` → `200`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`SquareHoleTilings[1,0,6]` → `327680`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`SquareHoleTilings[2,2,9]` → `5492189429760`

All commands returned exact rational outputs; the `SquareHole*` checks exercise the new $g/h$-based hole enumeration, with the $(2,2,9)$ case relying on on-demand recursive catalogue generation.
