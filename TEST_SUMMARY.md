# Test Summary

Commands executed with `/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe`:
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementProbabilityCenter[5]` → `5/16`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementProbabilityCenter[7]` → `1/4`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementProbabilityKnown[0,-2,7]` → `23/128`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`PlacementProbabilityKnown[4,-3,8]` → `35/256`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`CentralSquareHoleTilings[4]` → `200`
- `<< "src/AztecDiamond.wl"; AztecDiamond\`CreationRate[0,1,2]` → `1/2`

All commands returned exact rational outputs matching the formulas from the paper.
