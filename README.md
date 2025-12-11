# Aztec Diamond Probabilities (Mathematica / Wolfram Language)

This repo collects a small Wolfram Language toolkit implementing the key formulas from `reference_paper/main.tex` about placement probabilities and creation rates in Aztec diamonds.

## Contents
- `src/AztecDiamond.wl`: package with creation rates, placement probability helpers, and central hole tiling counts.
- `FORMULAS.md`: math references for the implemented expressions.
- `TEST_SUMMARY.md`: commands and results from the sanity checks run with `wolframscript`.

## Quick start
```bash
/mnt/d/Software/Wolfram\ Research/Mathematica/14.0/wolframscript.exe -code '<< "src/AztecDiamond.wl"; AztecDiamond`PlacementProbabilityKnown[0,-2,7]'
```

Recommended workflow inside a Wolfram session:
```wolfram
Needs["AztecDiamond`"]; (* loads src/AztecDiamond.wl *)
PlacementProbabilityCenter[5]          (* 5/16 *)
PlacementProbabilityKnown[4, -3, 8]    (* 35/256 *)
CreationRate[0, 1, 2]                  (* 1/2 *)
CentralSquareHoleTilings[4]            (* 200 *)
```

## API highlights
- `KravchukCoefficient[a,b,n]`: implements $\Krav(a,b;n)$.
- `CreationRate[l,m,n]`: uses $\Cr(l,m;n)=2^{-(n-1)}\Krav(a,b;n-1)\Krav(b,a;n-1)$ with $a=(l+m+n-1)/2$, $b=(l-m+n-1)/2$ when the parity/diamond constraints are met.
- `PlacementProbabilityCenter[n]`: closed forms for $\mathbb{P}(0,0;n)$ from the paper (nonzero for $n \equiv 1,3 \pmod 4$).
- `PlacementProbabilityKnown[l,m,n]`: applies the stored rational functions $f_{l,m,\alpha}(p)$ harvested from the article (see `FORMULAS.md` for the list).
- `PlacementProbability[l,m,n]`: convenience wrapper that falls back to `PlacementProbabilityCenter` or returns `Missing` if the location is not in the current catalogue.
- `CentralSquareHoleTilings[n]`: tiling counts for a central $2\times 2$ hole when $n=4p$ or $n=4p+1$.

## Notes and limits
- The catalogue of rational functions currently matches the explicit examples listed in the paper; other locations return `Missing["UnknownPlacement", ...]`.
- The coordinate system matches the paper: $(l,m)$ denotes the lower edge midpoint of a horizontal domino whose left square is black; parity is enforced automatically.
- Running commands from `wolframscript` is easiest via the Windows path `/mnt/d/Software/Wolfram Research/Mathematica/14.0/wolframscript.exe` from WSL as shown above.

