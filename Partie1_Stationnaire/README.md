# 🧱 Partie I : problème stationnaire (Exercice 1)

$$
u - \operatorname{div}(\sigma\nabla u) = f \ \text{ dans } \Omega = ]0,9[\times]0,2[, \qquad u = 0 \ \text{ sur } \partial\Omega
$$

⬅️ [Retour au README principal](../README.md)

## ▶ Scripts

| Script | Questions | Ce qu'il fait |
|:--|:--:|:--|
| `principal_stationnaire_validation.m` | 1.10 – 1.12 | Résout le cas σ = 1 avec la solution exacte $u=\sin(\pi x)\sin(\tfrac{\pi}{2}y)$, calcule les erreurs L² et H¹, puis trace la convergence en fonction de h |
| `principal_stationnaire.m` | 1.13 – 1.14 | Source gaussienne centrée en (4.5, 1) : d'abord σ constant par morceaux, puis σ₂ oscillant |

Lancement : `cd Partie1_Stationnaire` puis `principal_stationnaire` dans MATLAB.

## ◆ Données de cette partie

| `cas` | σ₁ | σ₂ | f |
|:--|:--:|:--:|:--|
| `"Partie 1 - validation"` | 1 | 1 | $u\,(1+\pi^2+\pi^2/4)$ |
| `"Partie 1 - Q1.13"` | 6 | $\sqrt3/2$ | $600\,\exp\!\big(-(\tfrac{2x-9}{7.2})^2-(\tfrac{y-1}{0.8})^2\big)$ |
| `"Partie 1 - Q1.14"` | 6 | $\tfrac14(2+\sin k\pi x)(2+\sin k\pi y)$ | idem |

Pour Q1.14, la valeur de **k** (4, 8 ou 12) se règle dans `sigma_2.m`.

## ● Routines

`lecture_msh` · `matM_elem` (masse exacte) · `matK_elem` (rigidité, Gauss-Legendre 3 points) · `elimine` (pseudo-élimination) · `affiche` · `afficheSigma` · `affichemaillage`

## 🗺 Maillages

`maillages/geomRect.geo` (Gmsh) et les maillages `geomRect_02`, `_01`, `_005` et `_002.msh` (h = 0.2, 0.1, 0.05 et 0.02).
Les erreurs reportées dans `principal_stationnaire_validation.m` ont été calculées sur ces quatre maillages.

## 🖼 Figures

| Fichier | Contenu |
|:--|:--|
| `erreur_L2_H1.png` | Convergence : pente ≈ 1.90 en L², ≈ 1.05 en H¹ |
| `Res_num_Q1_13_u.png` · `Res_num_Q1_13_sigma.png` | Q1.13 : solution et σ |
| `Res_num_Q1_14_u(k).png` · `Res_num_Q1_14_sigma(k).png` | Q1.14 pour k = 4, 8, 12 |
