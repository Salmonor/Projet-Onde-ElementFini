function Kel = matK_elem(S1, S2, S3, Reftri)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% matK_elem :
% calcul la matrices de raideur elementaire en P1 lagrange.
%
% SYNOPSIS [Kel] = mat_elem(S1, S2, S3)
%          
% INPUT * S1, S2, S3 : les 2 coordonnees des 3 sommets du triangle 
%                      (vecteurs reels 1x2)
%       * Reftri : reference du triangle.
%
% OUTPUT * Kel matrice de raideur elementaire (matrice 3x3)
%
% NOTE (1) le calcul utilise une formule de quadrature de Gauss-Legendre.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if Reftri ~= 1 && Reftri ~= 2
    error('Un des triangles a une réference differente de 1 et 2.');
end

% preliminaires, pour faciliter la lecture.
x1 = S1(1); y1 = S1(2);
x2 = S2(1); y2 = S2(2);
x3 = S3(1); y3 = S3(2);

% Points et poids de quadrature.
S_hat(:,1) = [1/6; 1/6];
S_hat(:,2) = [2/3; 1/6];
S_hat(:,3) = [1/6, 2/3];
w0 = 1/6;

% Gradients des fonctions de base sur le triangle de reference.
% A COMPLETER

% Transformation géométrique associée au triangle courant.
B_l = % A COMPLETER
S_l = % A COMPLETER

% Boucle sur les fonctions de bases locales.
Kel = ...;
% A COMPLETER

  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26


