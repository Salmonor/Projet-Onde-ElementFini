<div align="center">

# 🌊 Propagation d'ondes par éléments finis P1

**Simulation d'une lentille acoustique à gradient d'indice, en MATLAB, sur des maillages Gmsh**

*ANN1 · Méthode des éléments finis (2026)*

![MATLAB](https://img.shields.io/badge/MATLAB-code-e16737)
![Gmsh](https://img.shields.io/badge/maillages-Gmsh-3b7dd8)
![P1 Lagrange](https://img.shields.io/badge/EF-P1%20Lagrange-6f42c1)
![OS](https://img.shields.io/badge/OS-Windows%20%7C%20macOS%20%7C%20Linux-555)

<img src="Partie3_Lentille_Implicite/figures/lentille.gif" width="92%" alt="Onde plane traversant une lentille à gradient d'indice centrée en y = 1">

<sub>Une onde plane entre dans $\Omega_2$, où $\sigma_2(x,y) = 1 + (y-1)^2$ : l'onde y est plus lente au centre que sur les bords.<br>
Le front se courbe et <b>se focalise sur l'axe $y = 1$</b>. Maillage le plus fin, $h = 0.02$.</sub>

</div>

---

## 🧭 Le problème

On simule la propagation du son dans le rectangle $\Omega = ]0,9[\times]0,2[$, coupé en deux milieux $\Omega_1 = ]0,4.5[\times]0,2[$ et $\Omega_2 = ]4.5,9[\times]0,2[$ :

```
 (0,2) ┌────────────────────────┬────────────────────────┐ (9,2)
       │                        │                        │
       │      Ω₁   σ = σ₁       │      Ω₂   σ = σ₂       │
       │                        │                        │
 (0,0) └────────────────────────┴────────────────────────┘ (9,0)
                             x = 4.5
```

$$
\frac{\partial^2 u}{\partial t^2} - \operatorname{div}(\sigma \nabla u) = 0 \quad \text{dans } \Omega\times]0,t_{max}[,
\qquad u_{|t=0} = u_0,\quad \partial_t u_{|t=0} = u_1 .
$$

Le coefficient $\sigma = c^2$ est le carré de la vitesse locale des ondes. L'espace est discrétisé par **éléments finis $\mathbb{P}_1$** : on note $\mathbb{M}$ la matrice de masse et $\mathbb{K}$ la matrice de rigidité. Le temps est discrétisé par **différences finies**. Le sujet complet est dans [`TP_Ondes.pdf`](TP_Ondes.pdf).

---

## 🎚 Ce qui change d'une partie à l'autre : σ

Les trois parties utilisent **la même méthode** : mêmes éléments $\mathbb{P}_1$, mêmes routines d'assemblage, même domaine. **Ce qui change vraiment, c'est $\sigma$**, c'est-à-dire le milieu que traverse l'onde :

| | Ce qu'on résout | $\sigma_1$ sur $\Omega_1$ | $\sigma_2$ sur $\Omega_2$ |
|:--|:--|:--:|:--:|
| **Partie I** | problème stationnaire $u - \operatorname{div}(\sigma\nabla u) = f$ | $1$, puis $6$ | $1$, puis $\frac{\sqrt3}{2}$, puis $\frac14\left(2+\sin k\pi x\right)\left(2+\sin k\pi y\right)$ |
| **Partie II** | ondes en milieu **homogène** | $c^2 = 4$ | $c^2 = 4$ |
| **Partie III** | ondes à travers une **lentille** | $4$ | $1 + (y-1)^2$ |

Chaque dossier `PartieN_*` contient donc ses propres `sigma_1.m` et `sigma_2.m`, avec les valeurs de sa partie. Si l'on appelle le $\sigma$ d'une partie avec un cas d'une autre, il s'arrête sur une erreur explicite au lieu de calculer avec la mauvaise valeur.

---

## ⭐ Partie III : la lentille

<sub>📁 [`Partie3_Lentille_Implicite/`](Partie3_Lentille_Implicite) · toutes les figures sont calculées sur le **maillage le plus fin, $h = 0.02$** (≈ 52 000 nœuds)</sub>

### L'idée

Dans $\Omega_2$, la vitesse de propagation vaut

$$
c(y) = \sqrt{\sigma_2(y)} = \sqrt{1 + (y-1)^2},
$$

qui est **minimale sur l'axe $y = 1$** et augmente vers les bords. Une onde plane qui entre dans $\Omega_2$ avance donc plus vite en haut et en bas qu'au centre. Son front se creuse et **converge vers l'axe $y = 1$**, comme la lumière dans une lentille à gradient d'indice.

On part d'une onde plane, $u_0(x,y) = e^{-50(x-4)^2}$ et $u_1 = 0$, jusqu'à $t_{max} = 3$, avec des conditions aux bords mixtes :

```math
\begin{cases}
u = 0 & \text{sur } \Gamma_D = \lbrace 0, 9\rbrace \times ]0,2[ \quad \text{(bords gauche et droit)} \\
\partial_n u = 0 & \text{sur } \Gamma_N = ]0,9[ \times \lbrace 0, 2\rbrace \quad \text{(bords haut et bas)}
\end{cases}
```

Le maillage [`geomRect_2.geo`](Partie3_Lentille_Implicite/maillages/geomRect_2.geo) donne des références différentes à $\Gamma_D$ et $\Gamma_N$, et seule $\Gamma_D$ est pseudo-éliminée. La condition de Neumann homogène est naturelle et ne demande rien de plus.

<table>
<tr>
<td width="50%"><img src="Partie3_Lentille_Implicite/figures/sigma_lentille.png" alt="sigma de la lentille"></td>
<td width="50%"><img src="Partie3_Lentille_Implicite/figures/u_final_lentille.png" alt="Solution à t = 3"></td>
</tr>
<tr>
<td align="center">

<sub>$\sigma = 4$ sur $\Omega_1$ et $\sigma = 1 + (y-1)^2$ sur $\Omega_2$ (minimum en $y = 1$)</sub>

</td>
<td align="center">

<sub>**Solution à $t = 3$ :** le front courbé converge sur l'axe $y = 1$</sub>

</td>
</tr>
<tr>
<td width="50%"><img src="Partie3_Lentille_Implicite/figures/Energie_lentille.png" alt="Énergies lentille"></td>
<td width="50%"><img src="Partie3_Lentille_Implicite/figures/Interpolee_lentille.png" alt="Solution interpolée lentille"></td>
</tr>
<tr>
<td align="center">

<sub>**Énergies** $\mathcal{K}_h^{n+1/2}$, $\mathcal{P}_h^{n+1/2}$ et $\mathcal{E}_h^{n+1/2} = \mathcal{K}_h^{n+1/2} + \mathcal{P}_h^{n+1/2}$ (saute-mouton)</sub>

</td>
<td align="center">

<sub>**Signal** $t \mapsto u_h(x^\ast, 1, t)$ en quelques points $x^\ast$ de l'axe</sub>

</td>
</tr>
</table>

> En changeant $\sigma_2$ en $1 + \frac12\left(y - \frac32\right)^2$, on **déplace l'axe de focalisation en $y = 1.5$** (Q3.4) : voir les figures `*_lentille_2.*`.

### Schéma implicite

En Partie II, le schéma saute-mouton n'est stable que sous la condition CFL $\Delta t \le \Delta t_{\mathrm{CFL}}$, avec $\Delta t_{\mathrm{CFL}} \propto h$. Pour s'en affranchir, on utilise le schéma implicite :

$$
\mathbb{M}\,\frac{V^{n+1}-2V^n+V^{n-1}}{\Delta t^2} + \frac14\,\mathbb{K}\left(V^{n+1}+2V^n+V^{n-1}\right) = 0 .
$$

Il est **inconditionnellement stable**. À chaque pas, on résout

$$
\left(\mathbb{M} + \tfrac{\Delta t^2}{4}\mathbb{K}\right) V^{n+1} = 2\left(\mathbb{M} - \tfrac{\Delta t^2}{4}\mathbb{K}\right) V^n - \left(\mathbb{M} + \tfrac{\Delta t^2}{4}\mathbb{K}\right) V^{n-1}.
$$

La matrice $\mathbb{M} + \tfrac{\Delta t^2}{4}\mathbb{K}$ est symétrique définie positive. On calcule sa **factorisation de Cholesky** $R^\top R$ une seule fois au départ : chaque pas de temps se réduit ensuite à deux résolutions triangulaires.

<table>
<tr>
<td width="50%"><img src="Partie3_Lentille_Implicite/figures/lentille_impl.gif" alt="Lentille, schéma implicite"></td>
<td width="50%"><img src="Partie3_Lentille_Implicite/figures/Energie_impl.png" alt="Énergies schéma implicite"></td>
</tr>
<tr>
<td align="center">

<sub>**Lentille, schéma implicite** avec $\Delta t = 5\,\Delta t_{\mathrm{CFL}}$</sub>

</td>
<td align="center">

<sub>**Milieu homogène, schéma implicite :** $\mathcal{E}_h$ reste conservée avec $\Delta t = 5\,\Delta t_{\mathrm{CFL}}$</sub>

</td>
</tr>
</table>

---

## 🧱 Les bases : Parties I et II

**Partie I.** On valide l'assemblage $\mathbb{P}_1$ sur le problème stationnaire avec la solution exacte $u(x,y) = \sin(\pi x)\sin\left(\frac{\pi}{2}y\right)$. La rigidité est calculée par une quadrature de Gauss-Legendre à 3 points, ce qui permet un $\sigma$ variable.

**Partie II.** On résout l'équation des ondes avec le schéma saute-mouton et une masse condensée (diagonale) :

$$
\mathbb{M}\,\frac{V^{n+1}-2V^n+V^{n-1}}{\Delta t^2} + \mathbb{K}\,V^n = 0,
\qquad \text{stable si } \Delta t \le \Delta t_{\mathrm{CFL}} = \frac{2}{\sqrt{\rho\left(\mathbb{M}^{-1}\mathbb{K}\right)}} .
$$

<table>
<tr>
<th width="50%">Partie I : convergence</th>
<th width="50%">Partie II : condition CFL</th>
</tr>
<tr>
<td><img src="Partie1_Stationnaire/figures/erreur_L2_H1.png" alt="Convergence L2 et H1"></td>
<td><img src="Partie2_Saute_Mouton/figures/CFL_h_log.png" alt="CFL en fonction de h"></td>
</tr>
<tr>
<td align="center">

<sub>$\Vert u - u_h\Vert_{L^2} = O(h^{1.90})$ (théorie : $h^2$) et $\vert u - u_h\vert_{1} = O(h^{1.05})$ (théorie : $h$)</sub>

</td>
<td align="center">

<sub>Pente $1.00$, donc $\Delta t_{\mathrm{CFL}} \propto h$. À $0.95\,\Delta t_{\mathrm{CFL}}$, $\mathcal{E}_h$ est conservée. À $1.05\,\Delta t_{\mathrm{CFL}}$, elle explose ($\approx 10^{14}$).</sub>

</td>
</tr>
</table>

---

## ▶️ Lancer le code

Dans MATLAB, **se placer dans le dossier de la partie**, puis lancer le script :

```matlab
cd Partie3_Lentille_Implicite
principal_temporel_2              % lentille, saute-mouton
principal_temporel_2_implicite    % lentille, schéma implicite
principal_temporel_implicite      % milieu homogène, schéma implicite
```

Chaque dossier a un `README.md` qui détaille ses scripts et ses figures. Sur le maillage fin ($h = 0.02$), l'assemblage prend un peu de temps. Pour un essai rapide en Parties I et II, remplacez le maillage par `geomRect_02.msh` ($h = 0.2$) en tête de script.

---

<div align="center">
<sub>Projet réalisé en binôme : <b>Quentin Reydel</b> · <b>Thomas</b><br>
ANN1 · Méthode des éléments finis (2026)</sub>
</div>
