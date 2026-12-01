function val = sigma_1(x, y, cas)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% sigma_1 :          *** PARTIE II - Equation des ondes, saute-mouton ***
%
% Evaluation du coefficient sigma dans Omega_1 = ]0;4.5[ x ]0;2[.
%
% SYNOPSIS val = sigma_1(x, y, cas)
%
% INPUT * x, y : les 2 coordonnees du point ou on veut evaluer la fonction.
%       * cas  : cas traite (chaine de caracteres)
%                  "Partie 2 - homogene" -> sigma_1 = c^2 = 4  (c = 2)
%
% OUTPUT - val : valeur de sigma_1 au point (x, y).
%
% NOTE  Milieu homogène : sigma_1 = sigma_2 = c^2 sur tout Omega.
%       Les valeurs de sigma DIFFERENT d'une partie à l'autre du TP : un cas
%       inconnu provoque une erreur (protection contre l'utilisation du
%       sigma d'une autre partie).
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

switch cas

    case "Partie 2 - homogene"
        c = 2;        % vitesse de propagation
        val = c^2;

    otherwise
        error("sigma_1 (Partie II) : cas inconnu ""%s"". Lancez le script depuis le dossier de sa partie.", cas);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                     fin de la fonction
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26
