# Simulation d'ondes par éléments finis P1 — propagation, lentille, schémas en temps

Ce projet met en œuvre la méthode des éléments finis P1 pour résoudre
l'équation des ondes en régime temporel sur un domaine rectangulaire maillé par
Gmsh, avec un coefficient de raideur σ hétérogène qui nous permet de modéliser
une lentille à gradient d'indice. Deux schémas en temps sont implémentés et 
comparés : le saute-mouton (explicite, conditionné par la CFL) et le schéma
implicite (inconditionnellement stable).

Pour les détails du problème et de la modélisation, nous renvoyons à la lecture
du sujet 'TP_Ondes.pdf'

Pour guider la lecture du projet, nous avons crée plusieurs fichiers 'main'
correspondant chacun à la résolution d'un cas particulier du problème à 
l'aide d'une méthode explicitée ci-dessous :

-   **principal_stationnaire_validation.m** : réalise la **validation** du schéma
    explicite pour une solution u donnée et calcule les **erreurs L2 et H1** de
    la solution discrète obtenue vis-à-vis de u. Trace en outre le graphe
    (log(erreur),log(h)) pour différents pas de maillage h, à partir de données
    calculées au préalable

-   **principal_stationnaire.m** : propose la résolution numérique du cas de la
    question 1.14 du sujet (source acoustique gaussienne placée en _(4.5,1)_)
    dans le cas d'un matériau **hétérogène** à σ constant par morceaux puis à σ
    variable dans Ω<sub>2</sub>

-   **principal_temporel.m** : propose la résolution numérique de l'équation de 
    propagation des ondes dans le temps et l'espace via un schéma **explicite**
    (saute-mouton) dans le cas d'un matériau **homogène** à σ constant

-   **principal_temporel_implicite.m** : propose la résolution numérique de l'équation
    de propagation des ondes dans le temps et l'espace via un schéma **implicite**
    dans le cas d'un matériau **homogène** à σ constant

-   **principal_temporel_2.m** : propose la résolution numérique de l'équation de 
    propagation des ondes dans le temps et l'espace via un schéma **explicite**
    (saute-mouton) dans le cas d'un matériau **hétérogène** à gradient d'indice
    (lentille)

-   **principal_temporel_2_implicite.m** : propose la résolution numérique de l'équation de 
    propagation des ondes dans le temps et l'espace via un schéma **implicite**
    dans le cas d'un matériau **hétérogène** à gradient d'indice (lentille)

Ces quatre dernières routines tracent par ailleurs l'évolution de **l'énergie
(potentielle et cinétique) au cours du temps**, l'évolution temporelle locale
de la **solution interpolée en certains points** arbitraires et **l'évolution
temporelle globale de l'onde dans le milieu**.
