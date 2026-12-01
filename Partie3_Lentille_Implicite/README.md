# 🔍 Partie III : lentille et schéma implicite (Exercice 3)

⬅️ [Retour au README principal](../README.md)

Cette partie regroupe les deux extensions du sujet :

1. **Simulation d'une lentille** (Q3.1 – 3.4) : milieu hétérogène et conditions aux bords mixtes.
2. **Schéma implicite** (Q3.5 – 3.6) : inconditionnellement stable, comparé au saute-mouton.

## ▶ Scripts

| Script | Questions | Milieu | Schéma | Maillage |
|:--|:--:|:--|:--|:--|
| `principal_temporel_2.m` | 3.2 – 3.4 | lentille | saute-mouton, $\Delta t = 0.95\,\overline{\Delta t}$ | `geomRect_2.msh` |
| `principal_temporel_2_implicite.m` | 3.2 – 3.6 | lentille | implicite, $\Delta t = 5\,\overline{\Delta t}$ | `geomRect_2.msh` |
| `principal_temporel_implicite.m` | 3.5 – 3.6 | homogène (config. Partie II) | implicite, $\Delta t = 5\,\overline{\Delta t}$ | `geomRect_002.msh` |

Lancement : `cd Partie3_Lentille_Implicite` puis, par exemple, `principal_temporel_2` dans MATLAB.

## ◆ Données de cette partie

| `cas` | σ₁ | σ₂ | Donnée initiale | Bords |
|:--|:--:|:--:|:--|:--|
| `"Partie 3 - lentille"` | 4 | $1 + g\,(y-y_0)^2$ | $u_0 = e^{-50(x-4)^2}$ (onde plane) | Dirichlet en $x = 0, 9$ · Neumann en $y = 0, 2$ |
| `"Partie 3 - homogene"` | $c^2 = 4$ | $c^2 = 4$ | $u_0 = e^{-50((x-3)^2+(y-1)^2)}$ | Dirichlet partout |

Paramètres de la lentille, réglables dans `sigma_2.m` :

| g | y₀ | Usage | Figures |
|:--:|:--:|:--|:--|
| 1 | 1 | sujet (Q3.3) | `*lentille.*` |
| 0.5 | 1.5 | autre point de focalisation (Q3.4) | `*lentille_2.*` |

## 🧩 Conditions aux bords mixtes

Le fichier `maillages/geomRect_2.geo` donne des références physiques distinctes aux bords :
**référence 1 = Γ_D** (bords gauche et droit) et **référence 2 = Γ_N** (bords haut et bas).
`elimine.m` ne pseudo-élimine que les nœuds de référence 1. La condition de Neumann homogène est naturelle et ne demande rien de plus.

## ● Routines

`propage_implicite` (Cholesky de $\mathbb{M}+\tfrac{\Delta t^2}{4}\mathbb{K}$, calculée une fois au départ) · `propage_cond` · `assembleMCondK` · `interpolationP1` · `lecture_msh` · `matK_elem` · `elimine` · `affiche` · `afficheSigma`

## 🖼 Figures

| Fichier | Contenu |
|:--|:--|
| `sigma_lentille.png` · `u_final_lentille.png` · `lentille.gif` | Lentille (g = 1, y₀ = 1) : σ, solution à t = 3, animation |
| `Energie_lentille.png` · `Interpolee_lentille.png` | Énergies et solution interpolée (lentille, saute-mouton) |
| `*_lentille_2.*` | Lentille modifiée (g = 0.5, y₀ = 1.5) |
| `*_lentille_impl.*` | Lentille avec le schéma implicite |
| `Energie_impl.png` · `Interpolee_impl.png` · `u_final_impl.png` · `prop_temp_impl.gif` | Milieu homogène avec le schéma implicite, à comparer à la Partie II |
