(* ::Package:: *)
(* Aztec diamond placement probabilities and creation rates following reference_paper/main.tex. *)

BeginPackage["AztecDiamond`"];

KravchukCoefficient::usage = "KravchukCoefficient[a,b,n] gives the Kravchuk polynomial value \\Krav(a,b;n) as defined in the paper.";
CreationRate::usage = "CreationRate[l,m,n] returns the creation rate \\Cr(l,m;n) for an Aztec diamond of size n (n>=1).";
UniversalFactor::usage = "UniversalFactor[p,alpha] evaluates 2^(-4 p - alpha) Binomial[2 p - 1,p]^2 used in the 1/4-phenomenon.";
PlacementProbabilityCenter::usage = "PlacementProbabilityCenter[n] returns the closed-form probability for a horizontal domino centered at the origin in a size-n Aztec diamond when known.";
PlacementProbabilityKnown::usage = "PlacementProbabilityKnown[l,m,n] returns the placement probability using the precomputed rational functions f_{l,m,alpha}(p) from the paper when available.";
PlacementProbability::usage = "PlacementProbability[l,m,n] attempts to return a probability using center formulas and the stored rational functions; returns Missing[..] when the position is outside the current catalogue.";
SquareHoleRationalFunctions::usage = "SquareHoleRationalFunctions[l,m,n] returns an association with g_{l,m,alpha}(p) and h_{l,m,alpha}(p) as pure functions when n=4p+alpha.";
SquareHoleTilings::usage = "SquareHoleTilings[l,m,n] counts domino tilings of the size-n Aztec diamond with a 2x2 square hole centred at (l,m) using the g/h structure from Corollary 6.1.";
CentralSquareHoleTilings::usage = "CentralSquareHoleTilings[n] gives the exact number of domino tilings of an Aztec diamond of size n with a central 2x2 hole for n=4p or n=4p+1.";
KnownRationalFunctions::usage = "Association containing rational functions f_{l,m,alpha}(p) harvested from the paper.";
ComputedRationalFunctions::usage = "Association storing rational functions f_{l,m,alpha}(p) computed on demand via recursion.";
PlacementRationalFunction::usage = "PlacementRationalFunction[l,m,n] computes and returns a pure function of p for f_{l,m,alpha}(p) using the recursive scheme from Section 2 of the paper.";

Begin["`Private`"];

ClearAll[
  KravchukCoefficient,
  CreationRate,
  UniversalFactor,
  PlacementProbabilityCenter,
  PlacementProbabilityKnown,
  PlacementProbability,
  SquareHoleRationalFunctions,
  SquareHoleTilings,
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
ComputedRationalFunctions = <||>;

PlacementProbabilityCenter[n_Integer?Positive] := Module[
  {alpha = Mod[n, 4], p},
  p = (n - alpha)/4;
  Which[
    alpha == 1, 1/4 + UniversalFactor[p, alpha]*2,
    alpha == 3, 1/4,
    True, 0
  ]
];

stepMinusOne[alpha_Integer] := If[alpha == 0, {-1, 3}, {0, alpha - 1}];
stepPlusOne[alpha_Integer] := If[alpha == 3, {1, 0}, {0, alpha + 1}];

CreationRateFunction[l_Integer, m_Integer, alpha_Integer] :=
  CreationRateFunction[l, m, alpha] = Function[
    {p},
    Simplify[
      CreationRate[l, m, 4 p + Mod[alpha, 4]],
      Assumptions -> p >= 1 && Element[p, Integers]
    ]
  ];

PlacementProbabilityRecursive[l_Integer, m_Integer, alpha_Integer] :=
  PlacementProbabilityRecursive[l, m, alpha] = Module[
    {lpos = Abs[l], a = Mod[alpha, 4], key, parityOK, baseF, shift, a1,
     probPrev, probNext, crTerm, probWest, probNorth, probSouth},
    key = {lpos, m, a};
    (* parity: left square black iff l+m ≡ a+1 mod 2 *)
    parityOK = EvenQ[lpos + m - (a + 1)];
    If[! parityOK, Return[Function[{p}, 0]]];

    (* base at the origin *)
    If[lpos == 0 && m == 0,
      Return[
        Switch[a,
          1, Function[{p}, 1/4 + UniversalFactor[p, a]*2],
          3, Function[{p}, 1/4],
          _, Function[{p}, 0]
        ]
      ]
    ];

    (* short-circuit with known or computed rational functions *)
    With[{fKnown = Lookup[Join[KnownRationalFunctions, ComputedRationalFunctions], Key[key], Missing["Unknown"]]},
      If[! MatchQ[fKnown, Missing[__]],
        Return[Function[{p}, 1/4 + UniversalFactor[p, a] fKnown[p]]]
      ];
    ];

    Which[
      m > 0,
        {shift, a1} = stepMinusOne[a];
        probPrev = PlacementProbabilityRecursive[lpos, m - 1, a1];
        crTerm = CreationRateFunction[lpos, m, a];
        Function[{p},
          Simplify[
            probPrev[p + shift] + crTerm[p]/2,
            Assumptions -> p >= 1 && Element[p, Integers]
          ]
        ],
      m < 0,
        {shift, a1} = stepPlusOne[a];
        probNext = PlacementProbabilityRecursive[lpos, m + 1, a1];
        crTerm = CreationRateFunction[lpos, m + 1, a1];
        Function[{p},
          Simplify[
            probNext[p + shift] - crTerm[p + shift]/2,
            Assumptions -> p >= 1 && Element[p, Integers]
          ]
        ],
      True,
        (* m == 0 and l > 0: use orientation identity *)
        probWest = PlacementProbabilityRecursive[lpos - 1, -1, a];
        probNorth = PlacementProbabilityRecursive[1, lpos - 1, a];
        probSouth = PlacementProbabilityRecursive[0, -lpos, a];
        Function[{p},
          Simplify[
            1 - probWest[p] - probNorth[p] - probSouth[p],
            Assumptions -> p >= 1 && Element[p, Integers]
          ]
        ]
    ]
  ];

PlacementRationalFunction[l_Integer, m_Integer, n_Integer?Positive] := Module[
  {a = Mod[n, 4], key, probFunc, f},
  If[OddQ[l + m - (a + 1)], Return[Missing["ParityMismatch"]]];
  probFunc = PlacementProbabilityRecursive[l, m, a];
  f = Function[{p},
    Simplify[
      (probFunc[p] - 1/4)/UniversalFactor[p, a],
      Assumptions -> p >= 1 && Element[p, Integers]
    ]
  ];
  key = {Abs[l], m, a};
  ComputedRationalFunctions = Append[ComputedRationalFunctions, key -> f];
  f
];

PlacementProbabilityKnown[l_Integer, m_Integer, n_Integer?Positive] := Module[
  {alpha = Mod[n, 4], p, f, key},
  If[OddQ[l + m - (Mod[n, 4] + 1)], Return[0]];
  p = (n - alpha)/4;
  If[! IntegerQ[p] || p < 0, Return[Missing["InvalidSize", "Size n does not fit 4p+alpha with p>=0."]]];
  key = {Abs[l], m, alpha};
  f = Lookup[Join[KnownRationalFunctions, ComputedRationalFunctions], Key[key], Missing["Unknown"]];
  If[MatchQ[f, Missing[__]],
    f = PlacementRationalFunction[l, m, n];
  ];
  1/4 + UniversalFactor[p, alpha] f[p]
];

PlacementProbability[l_Integer, m_Integer, n_Integer?Positive] := Module[
  {alpha = Mod[n, 4]},
  If[OddQ[l + m - (alpha + 1)], Return[0]];
  Which[
    l == 0 && m == 0, PlacementProbabilityCenter[n],
    True,
    PlacementProbabilityKnown[l, m, n]
  ]
];

SquareHoleRationalFunctions[l_Integer, m_Integer, n_Integer?Positive] :=
  SquareHoleRationalFunctions[l, m, n] = Module[
    {alpha = Mod[n, 4], p = (n - Mod[n, 4])/4, parityOK, fList, missing, pVar = Unique["p"]},
    If[! IntegerQ[p] || p < 0,
      Return[Missing["InvalidSize", "Size n does not fit 4p+alpha with p>=0."]]
    ];
    If[l == 0 && m == 0 && MemberQ[{0, 1}, alpha],
      Return[<|"g" -> Function[{pVar}, If[alpha == 0, 4, 8]], "h" -> Function[{pVar}, If[alpha == 0, 2, 8]]|>]
    ];
    parityOK = EvenQ[l + m - (alpha + 1)];
    If[! parityOK,
      Return[Missing["ParityMismatch", "Requires l+m == alpha+1 (mod 2) for the hole centre in size n=4p+alpha."]]
    ];
    (* g and h follow Corollary 6.1: sum and pairwise products of the four rotated f_{l,m,alpha}(p). *)
    fList = PlacementRationalFunction @@@ {{l, m, n}, {-l, -m, n}, {-m, l, n}, {m, -l, n}};
    missing = SelectFirst[fList, MatchQ[#, Missing[__]] &, None];
    If[missing =!= None, Return[missing]];
    <|
      "g" -> Function[{pVar},
        Simplify[
          Total[Through[fList[pVar]]],
          Assumptions -> pVar >= 0 && Element[pVar, Integers]
        ]
      ],
      "h" -> Function[{pVar},
        Simplify[
          fList[[1]][pVar] fList[[2]][pVar] + fList[[3]][pVar] fList[[4]][pVar],
          Assumptions -> pVar >= 0 && Element[pVar, Integers]
        ]
      ]
    |>
  ];

SquareHoleTilings[l_Integer, m_Integer, n_Integer?Positive] := Module[
  {alpha = Mod[n, 4], p = (n - Mod[n, 4])/4, gh, uf},
  If[! IntegerQ[p] || p < 0, Return[Missing["InvalidSize", "Size n does not fit 4p+alpha with p>=0."]]];
  If[l == 0 && m == 0 && MemberQ[{0, 1}, alpha], Return[CentralSquareHoleTilings[n]]];
  gh = SquareHoleRationalFunctions[l, m, n];
  If[MatchQ[gh, Missing[__]], Return[gh]];
  uf = UniversalFactor[p, alpha];
  2^((n + 1) n/2)*
    (1/8 + uf/4*gh["g"][p] + uf^2*gh["h"][p])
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
