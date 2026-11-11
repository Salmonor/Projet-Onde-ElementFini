function Io = interpolationP1(Coorneu, Numtri, CoordsInterpPnts)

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
Io = zeros(N_interp,Nbpt);
Nbtri=size(Numtri,1);
done = False(N_interp,1);

for l=1:Nbtri
    idx = Numtri(l,:);
    S1 = Coorneu(Numtri(l,1),:);
    S2 = Coorneu(Numtri(l,2),:);
    S3 = Coorneu(Numtri(l,3),:);

    D = det([S2-S3;S3-S1]);
    for p=1:N_interp
        if done(p) == False
            P=CoordsInterpPnts(p,:);
            l1 = det([S2-P ; S3-P]) / D;
            l2 = det([S3-P ; S1-P]) / D;
            l3 = 1 - l1 - l2;
            if min([l1 l2 l3]) >= 0
                Io(p,idx ) = [l1 l2 l3];
                done(p) = true;
            end
        end

    end 
end


