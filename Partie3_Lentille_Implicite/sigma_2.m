function val = sigma_2(x, y, cas)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% sigma_2 :        *** PARTIE III - Lentille & schéma implicite ***
%
% Evaluation du coefficient sigma dans Omega_2 = ]4.5;9[ x ]0;2[.
%
% SYNOPSIS val = sigma_2(x, y, cas)
%
% INPUT * x, y : les 2 coordonnees du point ou on veut evaluer la fonction.
%       * cas  : cas traite (chaine de caracteres)
%                  "Partie 3 - lentille" -> sigma_2 = 1 + g (y - y0)^2  (Q3.1 - Q3.4)
%                                           lentille à gradient d'indice
%                  "Partie 3 - homogene" -> sigma_2 = c^2 = 4, c=2       (Q3.5 - Q3.6)
%
% OUTPUT - val : valeur de sigma_2 au point (x, y).
%
% NOTE  Paramètres de la lentille :
%         g = 1   , y0 = 1    -> sujet (Q3.3)            figures *lentille.*
%         g = 0.5 , y0 = 1.5  -> autre focalisation (Q3.4) figures *lentille_2.*
%       Les valeurs de sigma DIFFERENT d'une partie à l'autre du TP : un cas
%       inconnu provoque une erreur (protection contre l'utilisation du
%       sigma d'une autre partie).
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

switch cas

    case "Partie 3 - lentille"
        g  = 1;       % courbure du profil d'indice
        y0 = 1;       % ordonnée de l'axe de la lentille
        val = 1 + g*(y - y0).^2;

    case "Partie 3 - homogene"
        c = 2;        % vitesse de propagation
        val = c^2;

    otherwise
        error("sigma_2 (Partie III) : cas inconnu ""%s"". Lancez le script depuis le dossier de sa partie.", cas);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                     fin de la fonction
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26
