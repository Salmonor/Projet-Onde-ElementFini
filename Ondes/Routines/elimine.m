function [AAE,FFE] = elimine(AA, FF, Refneu)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% elimine :
% Routine qui fait la pseudo-elimination pour les noeuds avec Refneu(i) = 1
% Conditions aux limites Dirichlet homogenes.
%
% SYNOPSIS elimine(AA,FF,Refneu)
%          
% INPUT * AA, FF, Refneu: La matrice et le second membre associes au
% probleme sans elimination et references des noeuds sur la frontiere
% Dirichlet.
%
% OUTPUT - AAE, FFE: On rend la matrice et le second membre une fois la 
% pseudo elimination realisee.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% On copie la matrice AA et le second membre dans AAE et FFE.
AAE = AA;
FFE = FF;

% Nombre de sommets dans la discretisation.
Nbpt = size(AAE,1);

for i = 1:Nbpt
    if Refneu(i) == 1
        FF(i) = 0;
        for j = 1:(i-1)
            AAE(i,j) = 0;
        end
        AAE(i,i) = 1;
        for j = (i+1):Nbpt
            AAE(i,j) = 0;
        end
    end
end


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26


