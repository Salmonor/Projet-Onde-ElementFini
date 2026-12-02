# 🔍 Part III: lens and implicit scheme (Exercise 3)

⬅️ [Back to the main README](../README.md)

This part covers the two extensions of the assignment:

1. **Simulating a lens** (Q3.1 – 3.4): heterogeneous medium and mixed boundary conditions.
2. **Implicit scheme** (Q3.5 – 3.6): unconditionally stable, compared with leapfrog.

All figures in this part were computed on the **finest mesh, h = 0.02**.

## ▶ Scripts

| Script | Questions | Medium | Scheme | Mesh |
|:--|:--:|:--|:--|:--|
| `principal_temporel_2.m` | 3.2 – 3.4 | lens | leapfrog, Δt = 0.95 Δt_CFL | `geomRect_2.msh` |
| `principal_temporel_2_implicite.m` | 3.2 – 3.6 | lens | implicit, Δt = 5 Δt_CFL | `geomRect_2.msh` |
| `principal_temporel_implicite.m` | 3.5 – 3.6 | homogeneous (Part II setup) | implicit, Δt = 5 Δt_CFL | `geomRect_002.msh` |

Run: `cd Partie3_Lentille_Implicite`, then e.g. `principal_temporel_2` in MATLAB.

## ◆ Data for this part

- **`"Partie 3 - lentille"`**: $\sigma_1 = 4$ and $\sigma_2(x,y) = 1 + g\,(y - y_0)^2$, starting from a plane wave $u_0(x,y) = e^{-50(x-4)^2}$, $u_1 = 0$. Dirichlet on the left and right edges, Neumann on the top and bottom edges.
- **`"Partie 3 - homogene"`**: $\sigma_1 = \sigma_2 = c^2 = 4$, initial data $u_0(x,y) = e^{-50\left((x-3)^2+(y-1)^2\right)}$, Dirichlet on the whole boundary.

The lens parameters are set in `sigma_2.m`:

- $g = 1$, $y_0 = 1$: assignment setup (Q3.3), figures `*lentille.*`
- $g = 0.5$, $y_0 = 1.5$: another focal axis (Q3.4), figures `*lentille_2.*`

## 🧩 Mixed boundary conditions

`maillages/geomRect_2.geo` gives the boundary edges separate physical tags:
**tag 1 = Γ_D** (left and right edges) and **tag 2 = Γ_N** (top and bottom edges).
`elimine.m` only pseudo-eliminates nodes with tag 1. The homogeneous Neumann condition is natural and needs nothing more.

## ● Routines

`propage_implicite` (Cholesky factorisation of M + Δt²/4 K, computed once) · `propage_cond` · `assembleMCondK` · `interpolationP1` · `lecture_msh` · `matK_elem` · `elimine` · `affiche` · `afficheSigma`

## 🖼 Figures

| File | Content |
|:--|:--|
| `sigma_lentille.png` · `u_final_lentille.png` · `lentille.gif` | Lens (g = 1, y₀ = 1): σ, solution at t = 3, animation |
| `Energie_lentille.png` · `Interpolee_lentille.png` | Energies and interpolated solution (lens, leapfrog) |
| `*_lentille_2.*` | Modified lens (g = 0.5, y₀ = 1.5) |
| `*_lentille_impl.*` | Lens with the implicit scheme |
| `Energie_impl.png` · `Interpolee_impl.png` · `u_final_impl.png` · `prop_temp_impl.gif` | Homogeneous medium with the implicit scheme, to compare with Part II |
