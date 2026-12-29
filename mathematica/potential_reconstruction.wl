(* ::Package:: *)

(* ::Title:: *)
(*Reconstruction of the scalar field self-interaction potential*)


(* ::Text:: *)
(*Computes the potential U(phi) that generates the rescaled energy density*)
(*rhoTil(alpha) = rhoInf + eta Sech[gamma alpha]^2 along a collapsing trajectory, by solving*)
(*   U(alpha) = Exp[-6 alpha] rhoTil'(alpha)/(6 lambda),*)
(*   alpha'(phi) = Sqrt[kappa (rhoTil + k^2)/(6 rhoTil - rhoTil')].*)
(*Units: c = G = 1 and fiducial volume v0 = 1, so that kappa = 8 Pi and lambda = 12/kappa.*)
(*The tables {phi, U(phi)} are exported to the folder "data" of the repository, where they are read by fig2.ipynb.*)


(* ::Section:: *)
(*Parameters*)


kappa = 8 Pi;
lambda = 12/kappa;

(* file name -> {rhoInf, eta, gamma, k} *)
cases = {
   "r4e3g10k1.txt" -> {4, 3, 10, 1},
   "r25e2g3k1.txt" -> {5/2, 2, 3, 1},
   "r10e3g5k1.txt" -> {10, 3, 5, 1}
   };

(* alpha(phi = 0). This choice is arbitrary: it only shifts U(phi) along phi, *)
(* as long as the Universe starts well before the bump (gamma alphaIn >> 1).  *)
alphaIn = 10;

(* Range and step of the exported tables *)
phiMin = -6; phiMax = -4; dphi = 1/500;


(* ::Section:: *)
(*Equations*)


rhoTil[a_, {rhoInf_, eta_, gamma_, k_}] := rhoInf + eta Sech[gamma a]^2;

(* Analytic derivative of rhoTil with respect to alpha *)
drhoTil[a_, {rhoInf_, eta_, gamma_, k_}] := -2 eta gamma Sech[gamma a]^2 Tanh[gamma a];

(* alpha(phi) for a collapsing Universe and a backward-propagating field *)
alphaofPhi[par : {rhoInf_, eta_, gamma_, k_}] := Module[{al, f},
   NDSolveValue[
    {al'[f] == Sqrt[kappa (rhoTil[al[f], par] + k^2)/(6 rhoTil[al[f], par] - drhoTil[al[f], par])],
     al[0] == alphaIn},
    al, {f, phiMin, 0},
    AccuracyGoal -> 10, PrecisionGoal -> 10, MaxStepSize -> 1/200, MaxSteps -> Infinity]
   ];

(* Potential as a function of alpha *)
Uofalpha[a_, par_] := Exp[-6 a] drhoTil[a, par]/(6 lambda);


(* ::Section:: *)
(*Output folder*)


scriptDir = If[StringQ[$InputFileName] && $InputFileName =!= "",
   DirectoryName[ExpandFileName[$InputFileName]],  (* run as a script *)
   NotebookDirectory[]                             (* evaluated in the front end *)
   ];
dataDir = FileNameJoin[{scriptDir, "..", "data"}];
If[! DirectoryQ[dataDir], CreateDirectory[dataDir]];


(* ::Section:: *)
(*Reconstruction and export*)


Do[
  Module[{file, par, sol, data},
   file = First[case];
   par = Last[case];
   sol = alphaofPhi[par];
   data = Table[N[{phi, Uofalpha[sol[phi], par]}], {phi, phiMin, phiMax, dphi}];
   Export[FileNameJoin[{dataDir, file}], data, "Table"];
   Print[file, ":  min U = ", Min[data[[All, 2]]], ",  max U = ", Max[data[[All, 2]]]];
   ],
  {case, cases}];
