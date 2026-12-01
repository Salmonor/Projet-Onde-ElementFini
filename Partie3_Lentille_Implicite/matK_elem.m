function Kel = matK_elem(S1, S2, S3, Reftri,cas)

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
grad_phi_hat(:,1) = [-1; -1];
grad_phi_hat(:,2) = [1; 0];
grad_phi_hat(:,3) = [0; 1];

% Transformation géométrique associée au triangle courant.
B_l = [S2-S1;S3-S1]';
S_l = S1;

% Boucle sur les fonctions de bases locales.
Kel = zeros(3);
grad_phi = B_l'\grad_phi_hat;
R_hat = B_l*S_hat + [S_l',S_l',S_l'];

if Reftri == 1
    sigma = [sigma_1(R_hat(1,1),R_hat(2,1),cas);
        sigma_1(R_hat(1,2),R_hat(2,2),cas);
        sigma_1(R_hat(1,3),R_hat(2,3),cas)];
else
    sigma = [sigma_2(R_hat(1,1),R_hat(2,1),cas);
        sigma_2(R_hat(1,2),R_hat(2,2),cas);
        sigma_2(R_hat(1,3),R_hat(2,3),cas)];
end

Kel = w0*abs(det(B_l)) * sum(sigma) * (grad_phi'*grad_phi);
% Cette formule est valable dans la mesure où grad_phi est constant


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26


