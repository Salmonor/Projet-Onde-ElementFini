# ⏱ Part II: wave equation and leapfrog scheme (Exercise 2)

$$
\mathbb{M}\,\frac{V^{n+1}-2V^n+V^{n-1}}{\Delta t^2} + \mathbb{K}\,V^n = 0,
\qquad \text{stable if } \Delta t \le \Delta t_{\mathrm{CFL}} = \frac{2}{\sqrt{\rho\left(\mathbb{M}^{-1}\mathbb{K}\right)}}
$$

⬅️ [Back to the main README](../README.md)

## ▶ Scripts

| Script | Question | What it does |
|:--|:--:|:--|
| `principal_CFL.m` | 2.7 | Computes the critical time step (with `eigs`) on the 4 meshes and plots it against h on a log-log scale |
| `principal_temporel.m` | 2.8 | Leapfrog propagation with Δt = 0.95 Δt_CFL: energies, solution interpolated at 5 points, animation `prop_temp.gif` |

Run: `cd Partie2_Saute_Mouton`, then `principal_temporel` in MATLAB.
To go above the CFL limit, change `cfl_factor` in `principal_temporel.m` (e.g. to 1.05).

## ◆ Data for this part

- **`"Partie 2 - homogene"`**: homogeneous medium, $\sigma_1 = \sigma_2 = c^2 = 4$ (wave speed $c = 2$).
- Initial data $u_0(x,y) = e^{-50\left((x-3)^2+(y-1)^2\right)}$, $u_1 = 0$, final time $t_{max} = 3$.
- Homogeneous Dirichlet condition on the whole boundary.

## ● Routines

`assembleMCondK` (lumped mass and stiffness, pseudo-eliminated) · `propage_cond` (leapfrog and energies) · `interpolationP1` (interpolation matrix) · `lecture_msh` · `matK_elem` · `elimine` · `affiche` · `afficheSigma`

## 🗺 Meshes

`maillages/geomRect.geo` and the meshes `geomRect_02`, `_01`, `_005`, `_002.msh` (h = 0.2 → 0.02).

## 🖼 Figures

| File | Content |
|:--|:--|
| `CFL_h_log.png` | Critical time step versus h: slope 1.00, so Δt_CFL is proportional to h |
| `Energie.png` | Energies K, P and E = K + P: E is conserved (Δt = 0.95 Δt_CFL) |
| `Deltat105.png` · `prop_temp105.gif` | Δt = 1.05 Δt_CFL: unstable, the energies blow up |
| `Interpolee_1.png` | Solution over time at (2,1), (4,1), (5.5,1), (7,1), (8.5,1) |
| `u_final.png` · `sigma.png` | Solution at t_max and coefficient σ |
| `prop_temp.gif` | Animation of the propagation |
