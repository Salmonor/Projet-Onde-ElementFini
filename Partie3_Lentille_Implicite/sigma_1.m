function val = sigma_1(x, y, cas)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% sigma_1 :        *** PARTIE III - Lentille & schéma implicite ***
%
% Evaluation du coefficient sigma dans Omega_1 = ]0;4.5[ x ]0;2[.
%
% SYNOPSIS val = sigma_1(x, y, cas)
%
% INPUT * x, y : les 2 coordonnees du point ou on veut evaluer la fonction.
%       * cas  : cas traite (chaine de caracteres)
%                  "Partie 3 - lentille" -> sigma_1 = 4             (Q3.1 - Q3.4)
%                  "Partie 3 - homogene" -> sigma_1 = c^2 = 4, c=2  (Q3.5 - Q3.6,
%                                           comparaison saute-mouton / implicite)
%
% OUTPUT - val : valeur de sigma_1 au point (x, y).
%
% NOTE  Les valeurs de sigma DIFFERENT d'une partie à l'autre du TP : un cas
%       inconnu provoque une erreur (protection contre l'utilisation du
%       sigma d'une autre partie).
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

switch cas

    case "Partie 3 - lentille"
        val = 4;

    case "Partie 3 - homogene"
        c = 2;        % vitesse de propagation
        val = c^2;

    otherwise
        error("sigma_1 (Partie III) : cas inconnu ""%s"". Lancez le script depuis le dossier de sa partie.", cas);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                     fin de la fonction
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26
