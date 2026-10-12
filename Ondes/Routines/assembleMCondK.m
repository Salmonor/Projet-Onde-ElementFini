function [MCond, K] = assembleMCondK(Coorneu, Refneu, Numtri, Reftri)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% assembleMCondK :
% assemble les matrices de masse condensée et de raideur globales en P1 lagrange.
%
% SYNOPSIS [MCond, K] = assembleMCondK(Coorneu, Numtri, Reftri)
%          
% INPUT  * Coorneu : coordonnees (x, y) des sommets (matrice reelle Nbpt x 2)
%        * Refneu : reference des sommets (vecteur entier Nbpt x 1)
%        * Numtri : liste de triangles 
%                   (3 numeros de sommets - matrice entiere Nbtri x 3)
%        * Reftri : reference des triangles (matrice entiere Nbtri x 1)
%
% OUTPUT * M matrice de masse globale (vecteur Nbpt)
%        * K matrice de raideur globale (matrice NbptxNbpt)
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Nbpt = size(Coorneu, 1);
Nbtri = size(Numtri, 1);

% Declarations des matrices EF.
KK = sparse(Nbpt,Nbpt);
MCondDiag = zeros(Nbpt, 1);

% Boucle d'assemblage sur les triangles.
for l=1:Nbtri
    
    S1 = Coorneu(Numtri(l,1), :);
    S2 = Coorneu(Numtri(l,2), :);
    S3 = Coorneu(Numtri(l,3), :);
    
    % Assemblage de la matrice de rigidité.
    % A COMPLETER
    
    % Assemblage de la diagonale de la matrice de masse.
    % A COMPLETER
    
end % for l

% Transformation de la diagonale en une matrice sparse.
MCond = spdiags(MCondDiag, 0, Nbpt, Nbpt);

% Pseudo élimination.
% A COMPLETER
end

  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26

