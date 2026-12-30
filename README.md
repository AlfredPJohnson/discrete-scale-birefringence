# discrete-scale-birefringence#

10.5281/zenodo.25773224

Discrete Scale-Invariant Duality and Parity-Violating Vacuum Propagation

**Author:** Alfred Parker Johnson  
**Date:** December 29, 2026  

## Overview
This repository contains the preprint manuscript and formal Lean 4 algebraic verification for **Discrete Scale-Invariant Duality and Parity-Violating Vacuum Propagation: A Geometric Mechanism for Cosmic Birefringence**.

Recent joint analyses of Cosmic Microwave Background (CMB) polarization from Planck and ACT DR6 ($\beta = 0.277^\circ \pm 0.057^\circ$, $4.8\sigma$) alongside polarized double radio galaxies from the ASKAP POSSUM survey ($\beta = 0.48^\circ \pm 0.35^\circ$, joint $5.0\sigma$ late-time rotation $\beta = 0.282^\circ \pm 0.056^\circ$) point toward isotropic cosmic birefringence. Rather than invoking unverified ultralight axion-like scalar fields, this work derives a parameter-free geometric mechanism from a compactified $3$-smooth dilation lattice $\Lambda(2,3) = \{2^a 3^b : a, b \in \mathbb{Z}\}$ with closure pivot $N = 2^4 \cdot 3^3 = 432$ and irreducible binary-ternary monodromy defect:

$$\delta_{\mathrm{mono}} = \frac{3^{12}}{2^{19}} - 1 = \frac{7153}{524{,}288} \approx 0.01364326$$

## Repository Contents
* `Discrete-Scale-Invariant-Duality-Cosmic-Birefringence.pdf` — Compiled preprint manuscript.
* `main.tex` — Publication-ready REVTeX 4-2 LaTeX source.
* `DiscreteBirefringenceCore.lean` — Machine-checked Lean 4 formalization verifying the closure pivot $N = 432$, reciprocal divisor involution $J_N(d) = N/d$, multiplicative closure of $\Lambda(2,3)$, and exact rational bounds on $\delta_{\mathrm{mono}}$ and $\beta_0$ with zero `sorry` placeholders.
* `lakefile.lean` & `lean-toolchain` — Standard Lake build configuration pinned to Lean `v4.38.0-rc2` and Mathlib 4.

## Verifying the Lean 4 Formalization
To verify the proofs locally using [elan / Lake](https://github.com/leanprover/elan):

```bash
lake exe cache get
lake build
```
