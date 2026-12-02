# 🧱 Part I: stationary problem (Exercise 1)

$$
u - \nabla\cdot(\sigma\nabla u) = f \ \text{ in } \Omega = ]0,9[\times]0,2[, \qquad u = 0 \ \text{ on } \partial\Omega
$$

⬅️ [Back to the main README](../README.md)

## ▶ Scripts

| Script | Questions | What it does |
|:--|:--:|:--|
| `principal_stationnaire_validation.m` | 1.10 – 1.12 | Solves the σ = 1 case against an exact solution, computes the L² and H¹ errors and plots convergence versus h |
| `principal_stationnaire.m` | 1.13 – 1.14 | Gaussian source centred at (4.5, 1): first a piecewise-constant σ, then an oscillating σ₂ |

Run: `cd Partie1_Stationnaire`, then `principal_stationnaire` in MATLAB.

## ◆ Data for this part

The variable `cas` set in each script selects the values used by `sigma_1.m`, `sigma_2.m` and `f.m`:

- **`"Partie 1 - validation"`**: $\sigma_1 = \sigma_2 = 1$, and $f$ is chosen so that the exact solution is $u(x,y) = \sin(\pi x)\sin\left(\frac{\pi}{2}y\right)$, i.e. $f = \left(1 + \pi^2 + \frac{\pi^2}{4}\right)u$.
- **`"Partie 1 - Q1.13"`**: $\sigma_1 = 6$, $\sigma_2 = \frac{\sqrt{3}}{2}$, and the Gaussian source

$$
f(x,y) = 600\,\exp\left(-\left(\frac{2x-9}{7.2}\right)^2 - \left(\frac{y-1}{0.8}\right)^2\right).
$$

- **`"Partie 1 - Q1.14"`**: $\sigma_1 = 6$, $\sigma_2(x,y) = \frac{1}{4}(2+\sin k\pi x)(2+\sin k\pi y)$, with the same $f$. The value of $k$ (4, 8 or 12) is set in `sigma_2.m`.

## ● Routines

`lecture_msh` · `matM_elem` (exact mass matrix) · `matK_elem` (stiffness, 3-point Gauss–Legendre) · `elimine` (pseudo-elimination) · `affiche` · `afficheSigma` · `affichemaillage`

## 🗺 Meshes

`maillages/geomRect.geo` (Gmsh) and the meshes `geomRect_02`, `_01`, `_005`, `_002.msh` (h = 0.2, 0.1, 0.05, 0.02).
The errors hard-coded in `principal_stationnaire_validation.m` for the convergence plot were computed on these four meshes.

## 🖼 Figures

| File | Content |
|:--|:--|
| `erreur_L2_H1.png` | Convergence: slope ≈ 1.90 in L², ≈ 1.05 in H¹ |
| `Res_num_Q1_13_u.png` · `Res_num_Q1_13_sigma.png` | Q1.13: solution and σ |
| `Res_num_Q1_14_u(k).png` · `Res_num_Q1_14_sigma(k).png` | Q1.14 for k = 4, 8, 12 |
