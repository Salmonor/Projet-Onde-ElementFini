# ⏱ Partie II : équation des ondes et schéma saute-mouton (Exercice 2)

$$
\mathbb{M}\,\frac{V^{n+1}-2V^n+V^{n-1}}{\Delta t^2} + \mathbb{K}\,V^n = 0,
\qquad \Delta t \le \overline{\Delta t} = \frac{2}{\sqrt{\rho(\mathbb{M}^{-1}\mathbb{K})}}
$$

⬅️ [Retour au README principal](../README.md)

## ▶ Scripts

| Script | Questions | Ce qu'il fait |
|:--|:--:|:--|
| `principal_CFL.m` | 2.7 | Calcule $\overline{\Delta t}$ (avec `eigs`) sur les 4 maillages et trace la CFL en fonction de h en log-log |
| `principal_temporel.m` | 2.8 | Propagation par saute-mouton avec $\Delta t = 0.95\,\overline{\Delta t}$ : énergies, solution interpolée en 5 points, animation `prop_temp.gif` |

Lancement : `cd Partie2_Saute_Mouton` puis `principal_temporel` dans MATLAB.
Pour passer au-dessus de la CFL, modifier `cfl_factor` dans `principal_temporel.m` (par exemple 1.05).

## ◆ Données de cette partie

| `cas` | σ₁ | σ₂ | Donnée initiale |
|:--|:--:|:--:|:--|
| `"Partie 2 - homogene"` | $c^2 = 4$ | $c^2 = 4$ | $u_0 = e^{-50((x-3)^2+(y-1)^2)}$, $u_1 = 0$, $t_{max} = 3$ |

Milieu **homogène** avec Dirichlet homogène sur tout le bord.

## ● Routines

`assembleMCondK` (masse condensée et rigidité, pseudo-éliminées) · `propage_cond` (saute-mouton et énergies) · `interpolationP1` (matrice d'interpolation) · `lecture_msh` · `matK_elem` · `elimine` · `affiche` · `afficheSigma`

## 🗺 Maillages

`maillages/geomRect.geo` et les maillages `geomRect_02`, `_01`, `_005` et `_002.msh` (h = 0.2 → 0.02).

## 🖼 Figures

| Fichier | Contenu |
|:--|:--|
| `CFL_h_log.png` | $\overline{\Delta t}$ en fonction de h : pente 1.00, donc $\overline{\Delta t} \propto h$ |
| `Energie.png` | Énergies K, P et E = K + P : E est conservée ($\Delta t = 0.95\,\overline{\Delta t}$) |
| `Deltat105.png` · `prop_temp105.gif` | $\Delta t = 1.05\,\overline{\Delta t}$ : instabilité, les énergies explosent |
| `Interpolee_1.png` | Solution interpolée au cours du temps en (2,1), (4,1), (5.5,1), (7,1), (8.5,1) |
| `u_final.png` · `sigma.png` | Solution à $t_{max}$ et coefficient σ |
| `prop_temp.gif` | Animation de la propagation |
