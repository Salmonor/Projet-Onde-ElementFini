function InterpolationOp = interpolationP1(Coorneu, Numtri, CoordsInterpPnts)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% interpTriP1 :
% Calcule la matrice des coefficients d'interpolation
%
% SYNOPSIS interpolationOp = interpolationP1Coorneu, Numtri, CoordsInterpPnts)
%
% INPUT  * Coorneu : coordonnees (x, y) des sommets (matrice reelle Nbpt x 2)
%        * Numtri : liste de triangles (3 numeros de sommets - matrice entiere Nbtri x 3)
%        * CoordsInterpPnts : coordonnées (x,y) des N* points d'interpolation
%                             (Matrice réelle N* x 2)
%
% OUTPUT * InterpolationOp : Matrice des coefficients d'interpolation
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

N_interp = size(CoordsInterpPnts,1);
Nbpt = size(Coorneu,1);
InterpolationOp = zeros(N_interp,)


