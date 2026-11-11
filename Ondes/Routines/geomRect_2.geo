Mesh.MshFileVersion = 2.2;

// definition du pas du maillage
h = 0.02;

// definition des points (en 3D, raison pour laquelle il y a un 0 en z)
Point(1) = {0, 0, 0, h};
Point(2) = {4.5, 0, 0, h};
Point(3) = {9, 0, 0, h};
Point(4) = {0, 2, 0, h};
Point(5) = {4.5, 2, 0, h};
Point(6) = {9, 2, 0, h};

// definition des segments qui relient les points
Line(1) = {4, 1};   // bord gauche  (x = 0) -> Gamma_D
Line(2) = {2, 5};   // interface interne (x = 4.5), pas sur le bord
Line(3) = {6, 3};   // bord droit   (x = 9) -> Gamma_D
Line(4) = {1, 2};   // bord bas gauche  (y = 0) -> Gamma_N
Line(5) = {3, 2};   // bord bas droit   (y = 0) -> Gamma_N
Line(6) = {5, 4};   // bord haut gauche (y = 2) -> Gamma_N
Line(7) = {5, 6};   // bord haut droit  (y = 2) -> Gamma_N

// definition des contours fermes
Line Loop(1) = {1, 4, 2, 6};
Line Loop(2) = {2, 5, 3, 7};

// definition des surfaces a partir des contours fermes
Plane Surface(1) = {1};
Plane Surface(2) = {2};

// definition des elements physiques

// Gamma_D = ({0} x ]0,2[) union ({9} x ]0,2[)  : bords lateraux gauche et droit
// Gamma_N = (]0,9[ x {0}) union (]0,9[ x {2})  : bords bas et haut

// Reference 1 = Dirichlet, reference 2 = Neumann.
Physical Line(1) = {1, 3};          // Gamma_D : lignes gauche et droite
Physical Line(2) = {4, 5, 6, 7};    // Gamma_N : lignes bas et haut

// Points physiques : coins de Gamma_D (1,4 a gauche ; 3,6 a droite)
Physical Point(1) = {1, 4};         // extremites de Gamma_D gauche
Physical Point(2) = {3, 6};         // extremites de Gamma_D droite

Physical Surface(1) = {1};
Physical Surface(2) = {2};