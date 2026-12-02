<div align="center">

# 🌊 Wave propagation with P1 finite elements

**Simulating an acoustic gradient-index lens in MATLAB, on Gmsh meshes**

*ANN1 · Finite Element Method (2026)*

![MATLAB](https://img.shields.io/badge/MATLAB-code-e16737)
![Gmsh](https://img.shields.io/badge/meshes-Gmsh-3b7dd8)
![P1 Lagrange](https://img.shields.io/badge/FEM-P1%20Lagrange-6f42c1)
![OS](https://img.shields.io/badge/OS-Windows%20%7C%20macOS%20%7C%20Linux-555)

<img src="Partie3_Lentille_Implicite/figures/lentille.gif" width="92%" alt="Plane wave crossing a gradient-index lens centred on y = 1">

<sub>A plane wave enters Ω₂, where σ₂ = 1 + (y − 1)² : the wave is slower on the axis than near the edges,<br>
so the front bends and <b>focuses on the axis y = 1</b>. Finest mesh, h = 0.02.</sub>

</div>

---

## 🧭 The problem

We simulate sound propagating in the rectangle $\Omega = ]0,9[\times]0,2[$, split into two media $\Omega_1 = ]0,4.5[\times]0,2[$ and $\Omega_2 = ]4.5,9[\times]0,2[$:

```
 (0,2) ┌────────────────────────┬────────────────────────┐ (9,2)
       │                        │                        │
       │      Ω₁   σ = σ₁       │      Ω₂   σ = σ₂       │
       │                        │                        │
 (0,0) └────────────────────────┴────────────────────────┘ (9,0)
                             x = 4.5
```

$$
\frac{\partial^2 u}{\partial t^2} - \nabla\cdot(\sigma \nabla u) = 0 \quad \text{in } \Omega\times]0,t_{max}[,
\qquad u(\cdot,0) = u_0,\quad \partial_t u(\cdot,0) = u_1 .
$$

The coefficient $\sigma = c^2$ is the square of the local wave speed. Space is discretised with **$\mathbb{P}_1$ Lagrange finite elements**, with mass matrix $\mathbb{M}$ and stiffness matrix $\mathbb{K}$, and time with **finite differences**. The full assignment (in French) is in [`TP_Ondes.pdf`](TP_Ondes.pdf).

---

## 🎚 What changes from one part to the next: σ

All three parts use **the same machinery**: the same $\mathbb{P}_1$ elements, assembly routines and domain. **What really changes is $\sigma$**, i.e. the medium the wave travels through.

- **Part I: stationary problem** $u - \nabla\cdot(\sigma\nabla u) = f$
  - validation: $\sigma_1 = \sigma_2 = 1$
  - Q1.13: $\sigma_1 = 6$ and $\sigma_2 = \frac{\sqrt{3}}{2}$
  - Q1.14: $\sigma_1 = 6$ and $\sigma_2(x,y) = \frac{1}{4}(2+\sin k\pi x)(2+\sin k\pi y)$, with $k = 4, 8, 12$
- **Part II: waves in a homogeneous medium**
  - $\sigma_1 = \sigma_2 = c^2 = 4$
- **Part III: waves through a lens**
  - $\sigma_1 = 4$ and $\sigma_2(x,y) = 1 + (y-1)^2$

Each `PartieN_*` folder therefore has its own `sigma_1.m` and `sigma_2.m` holding the values of that part. If a part's σ is called with another part's case, it stops with an explicit error instead of silently computing with the wrong values.

---

## ⭐ Part III: the lens

<sub>📁 [`Partie3_Lentille_Implicite/`](Partie3_Lentille_Implicite) · every figure in this part uses the **finest mesh, h = 0.02** (≈ 52 000 nodes)</sub>

### The idea

In $\Omega_2$ the wave speed is

$$
c(y) = \sqrt{\sigma_2(y)} = \sqrt{1 + (y-1)^2},
$$

which is **lowest on the axis $y = 1$** and grows towards the edges. A plane wave entering $\Omega_2$ therefore moves faster near the top and bottom than in the middle. Its front curves inwards and **converges onto the axis $y = 1$**, just like light in a gradient-index lens.

The simulation starts from a plane wave $u_0(x,y) = e^{-50(x-4)^2}$, $u_1 = 0$, up to $t_{max} = 3$, with mixed boundary conditions:

```math
\begin{cases}
u = 0 & \text{on } \Gamma_D = \lbrace 0, 9\rbrace \times ]0,2[ \quad \text{(left and right edges)} \\
\partial_n u = 0 & \text{on } \Gamma_N = ]0,9[ \times \lbrace 0, 2\rbrace \quad \text{(top and bottom edges)}
\end{cases}
```

The mesh [`geomRect_2.geo`](Partie3_Lentille_Implicite/maillages/geomRect_2.geo) gives $\Gamma_D$ and $\Gamma_N$ different physical tags, and only $\Gamma_D$ is pseudo-eliminated. The homogeneous Neumann condition is natural and needs no extra treatment.

<p align="center">
  <img src="Partie3_Lentille_Implicite/figures/sigma_lentille.png" width="49%" alt="sigma of the lens">
  <img src="Partie3_Lentille_Implicite/figures/u_final_lentille.png" width="49%" alt="Solution at t = 3">
</p>
<p align="center"><sub><b>Left:</b> σ = 4 in Ω₁ and σ = 1 + (y − 1)² in Ω₂ (minimum on y = 1) · <b>Right:</b> solution at t = 3, the curved front converges on y = 1</sub></p>

<p align="center">
  <img src="Partie3_Lentille_Implicite/figures/Energie_lentille.png" width="49%" alt="Energies, lens">
  <img src="Partie3_Lentille_Implicite/figures/Interpolee_lentille.png" width="49%" alt="Interpolated solution, lens">
</p>
<p align="center"><sub><b>Left:</b> kinetic, potential and total discrete energies (leapfrog) · <b>Right:</b> signal over time at a few points of the axis y = 1</sub></p>

> Changing $\sigma_2$ to $1 + \frac{1}{2}\left(y - \frac{3}{2}\right)^2$ **moves the focal axis to $y = 1.5$** (Q3.4): see the `*_lentille_2.*` figures.

### Implicit scheme

In Part II the leapfrog scheme is only stable under the CFL condition $\Delta t \le \Delta t_{\mathrm{CFL}}$, and $\Delta t_{\mathrm{CFL}}$ is proportional to $h$. To get rid of this constraint we use the implicit scheme

$$
\mathbb{M}\,\frac{V^{n+1}-2V^n+V^{n-1}}{\Delta t^2} + \frac{1}{4}\,\mathbb{K}\left(V^{n+1}+2V^n+V^{n-1}\right) = 0 ,
$$

which is **unconditionally stable**. Each time step solves

$$
\left(\mathbb{M} + \frac{\Delta t^2}{4}\mathbb{K}\right) V^{n+1} = 2\left(\mathbb{M} - \frac{\Delta t^2}{4}\mathbb{K}\right) V^n - \left(\mathbb{M} + \frac{\Delta t^2}{4}\mathbb{K}\right) V^{n-1}.
$$

The matrix $\mathbb{M} + \frac{\Delta t^2}{4}\mathbb{K}$ is symmetric positive definite. Its **Cholesky factorisation** $R^\top R$ is computed once at the start, so every time step only needs two triangular solves.

<p align="center">
  <img src="Partie3_Lentille_Implicite/figures/lentille_impl.gif" width="49%" alt="Lens, implicit scheme">
  <img src="Partie3_Lentille_Implicite/figures/Energie_impl.png" width="49%" alt="Energies, implicit scheme">
</p>
<p align="center"><sub><b>Left:</b> lens with the implicit scheme, Δt = 5 Δt<sub>CFL</sub> · <b>Right:</b> homogeneous medium with the implicit scheme, the total energy is still conserved at Δt = 5 Δt<sub>CFL</sub></sub></p>

---

## 🧱 The groundwork: Parts I and II

**Part I.** The $\mathbb{P}_1$ assembly is validated on the stationary problem against the exact solution $u(x,y) = \sin(\pi x)\sin\left(\frac{\pi}{2}y\right)$. The stiffness matrix uses a 3-point Gauss–Legendre quadrature, which handles a variable $\sigma$. The measured convergence rates are about $h^{1.90}$ in the $L^2$ norm (theory: $h^2$) and about $h^{1.05}$ in the $H^1$ semi-norm (theory: $h$).

**Part II.** The wave equation is solved with the leapfrog scheme and a lumped (diagonal) mass matrix:

$$
\mathbb{M}\,\frac{V^{n+1}-2V^n+V^{n-1}}{\Delta t^2} + \mathbb{K}\,V^n = 0,
\qquad \text{stable if } \Delta t \le \Delta t_{\mathrm{CFL}} = \frac{2}{\sqrt{\rho\left(\mathbb{M}^{-1}\mathbb{K}\right)}} .
$$

The log-log slope of $\Delta t_{\mathrm{CFL}}$ against $h$ is $1.00$, so $\Delta t_{\mathrm{CFL}}$ is proportional to $h$. With $\Delta t = 0.95\,\Delta t_{\mathrm{CFL}}$ the discrete energy is conserved. With $\Delta t = 1.05\,\Delta t_{\mathrm{CFL}}$ it blows up, to around $10^{14}$.

<p align="center">
  <img src="Partie1_Stationnaire/figures/erreur_L2_H1.png" width="49%" alt="L2 and H1 convergence">
  <img src="Partie2_Saute_Mouton/figures/CFL_h_log.png" width="49%" alt="CFL versus h">
</p>
<p align="center"><sub><b>Left:</b> Part I, L² and H¹ errors versus h · <b>Right:</b> Part II, critical time step versus h</sub></p>

---

## ▶️ Running the code

In MATLAB, **make the part's folder the current folder**, then run a script:

```matlab
cd Partie3_Lentille_Implicite
principal_temporel_2              % lens, leapfrog
principal_temporel_2_implicite    % lens, implicit scheme
principal_temporel_implicite      % homogeneous medium, implicit scheme
```

Each folder has its own `README.md` listing its scripts and figures. On the finest mesh (h = 0.02), assembly takes a while (about 45 s). A full lens run takes about 2–3 min with leapfrog and 4–5 min with the implicit scheme. For a quick test of Parts I and II, swap the mesh for `geomRect_02.msh` (h = 0.2) at the top of the script.

---

<div align="center">
<sub>Made by <b>Quentin Reydel</b> · <b>Thomas</b><br>
ANN1 · Finite Element Method (2026)</sub>
</div>
