(* ::Package:: *)
(* Aztec diamond placement probabilities and creation rates following reference_paper/main.tex. *)

BeginPackage["AztecDiamond`"];

KravchukCoefficient::usage = "KravchukCoefficient[a,b,n] gives the Kravchuk polynomial value \\Krav(a,b;n) as defined in the paper.";
CreationRate::usage = "CreationRate[l,m,n] returns the creation rate \\Cr(l,m;n) for an Aztec diamond of size n (n>=1).";
UniversalFactor::usage = "UniversalFactor[p,alpha] evaluates 2^(-4 p - alpha) Binomial[2 p - 1,p]^2 used in the 1/4-phenomenon.";
PlacementProbabilityCenter::usage = "PlacementProbabilityCenter[n] returns the closed-form probability for a horizontal domino centered at the origin in a size-n Aztec diamond when known.";
PlacementProbabilityKnown::usage = "PlacementProbabilityKnown[l,m,n] returns the placement probability using the precomputed rational functions f_{l,m,alpha}(p) from the paper when available.";
PlacementProbability::usage = "PlacementProbability[l,m,n] attempts to return a probability using center formulas and the stored rational functions; returns Missing[..] when the position is outside the current catalogue.";
CentralSquareHoleTilings::usage = "CentralSquareHoleTilings[n] gives the exact number of domino tilings of an Aztec diamond of size n with a central 2x2 hole for n=4p or n=4p+1.";
KnownRationalFunctions::usage = "Association containing rational functions f_{l,m,alpha}(p) harvested from the paper.";

Begin["`Private`"];

ClearAll[
  KravchukCoefficient,
  CreationRate,
  UniversalFactor,
  PlacementProbabilityCenter,
  PlacementProbabilityKnown,
  PlacementProbability,
  CentralSquareHoleTilings,
  KnownRationalFunctions
];

KravchukCoefficient[a_Integer?NonNegative, b_Integer?NonNegative, n_Integer?NonNegative] :=
  Sum[(-1)^j Binomial[b, j] Binomial[n - b, a - j], {j, 0, a}];

CreationRate[l_Integer, m_Integer, n_Integer?Positive] := Module[
  {n1 = n - 1, a, b},
  If[OddQ[l + m - n1] || Abs[l] + Abs[m] > n1, Return[0]];
  a = (l + m + n1)/2;
  b = (l - m + n1)/2;
  If[! IntegerQ[a] || ! IntegerQ[b] || a < 0 || b < 0 || a > n1 || b > n1, Return[0]];
  2^-n1 KravchukCoefficient[a, b, n1] KravchukCoefficient[b, a, n1]
];

UniversalFactor[p_, alpha_] := 2^(-4 p - alpha) Binomial[2 p - 1, p]^2;

KnownRationalFunctions = <|
  {0, 0, 1} -> Function[{p}, 2],
  {1, 1, 1} -> Function[{p}, 2],
  {2, 0, 1} -> Function[{p}, 2],
  {1, -1, 1} -> Function[{p}, -2],
  {0, -2, 1} -> Function[{p}, -2],
  {0, 0, 3} -> Function[{p}, 0],
  {1, -1, 3} -> Function[{p}, 0],
  {0, -1, 2} -> Function[{p}, 0],
  {1, 0, 2} -> Function[{p}, 0],
  {0, -2, 3} -> Function[{p}, -4 (1 + 2 p)^2/(1 + p)^2],
  {3, 1, 3} -> Function[{p}, 8 (1 + 2 p)/(1 + p)],
  {0, -4, 1} -> Function[{p}, -2 (5 + 6 p + 3 p^2)/(1 + p)^2],
  {0, -1, 0} -> Function[{p}, -1],
  {2, 3, 2} -> Function[{p}, 4 (-1 + 6 p + 8 p^2)/((1 + p) (-1 + 2 p))],
  {4, -3, 0} -> Function[{p}, (1 - 3 p - 6 p^2)/((1 + p) (-1 + 2 p))],
  {7, 6, 0} -> Function[{p},
    (-90 + 441 p + 756 p^2 - 497 p^3 - 462 p^4 + 84 p^5 + 56 p^6) /
      ((1 + p) (2 + p) (3 + p) (-5 + 2 p) (-3 + 2 p) (-1 + 2 p))
  ]
|>;

PlacementProbabilityCenter[n_Integer?Positive] := Module[
  {alpha = Mod[n, 4], p},
  p = (n - alpha)/4;
  Which[
    alpha == 1, 1/4 + UniversalFactor[p, alpha]*2,
    alpha == 3, 1/4,
    True, 0
  ]
];

PlacementProbabilityKnown[l_Integer, m_Integer, n_Integer?Positive] := Module[
  {alpha = Mod[n, 4], p, f, key},
  If[OddQ[l + m - (Mod[n, 4] + 1)], Return[0]];
  p = (n - alpha)/4;
  If[! IntegerQ[p] || p < 0, Return[Missing["InvalidSize", "Size n does not fit 4p+alpha with p>=0."]]];
  key = {l, m, alpha};
  f = Lookup[KnownRationalFunctions, Key[key], Missing["Unknown"]];
  If[MatchQ[f, Missing[__]], Return[Missing["UnknownPlacement", "No stored rational function for this location."]]];
  1/4 + UniversalFactor[p, alpha] f[p]
];

PlacementProbability[l_Integer, m_Integer, n_Integer?Positive] := Module[
  {alpha = Mod[n, 4]},
  If[OddQ[l + m - (alpha + 1)], Return[0]];
  Which[
    l == 0 && m == 0, PlacementProbabilityCenter[n],
    True,
    Module[{known = PlacementProbabilityKnown[l, m, n]},
      If[MatchQ[known, Missing[__]],
        known,
        known
      ]
    ]
  ]
];

CentralSquareHoleTilings[n_Integer?Positive] := Module[
  {alpha = Mod[n, 4], p = (n - Mod[n, 4])/4},
  Which[
    alpha == 0,
      2^(2 p (4 p + 1))*
        (1/8 + 2^(-4 p) Binomial[2 p - 1, p]^2 + 2^(-8 p + 1) Binomial[2 p - 1, p]^4),
    alpha == 1,
      2^((2 p + 1) (4 p + 1))*
        (1/8 + 2^(-4 p) Binomial[2 p - 1, p]^2 + 2^(-8 p + 1) Binomial[2 p - 1, p]^4),
    True,
      Missing["UnsupportedSize", "Central 2x2 hole counts implemented for sizes 4p or 4p+1 only."]
  ]
];

End[];

EndPackage[];
