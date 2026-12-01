function val = sigma_1(x, y, cas)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% sigma_1 :                     *** PARTIE I - Problème stationnaire ***
%
% Evaluation du coefficient sigma dans Omega_1 = ]0;4.5[ x ]0;2[.
%
% SYNOPSIS val = sigma_1(x, y, cas)
%
% INPUT * x, y : les 2 coordonnees du point ou on veut evaluer la fonction.
%       * cas  : cas traite (chaine de caracteres)
%                  "Partie 1 - validation" -> sigma_1 = 1   (Q1.10 - Q1.12)
%                  "Partie 1 - Q1.13"      -> sigma_1 = 6   (Q1.13)
%                  "Partie 1 - Q1.14"      -> sigma_1 = 6   (Q1.14)
%
% OUTPUT - val : valeur de sigma_1 au point (x, y).
%
% NOTE  Les valeurs de sigma DIFFERENT d'une partie à l'autre du TP : chaque
%       dossier PartieN_* possède ses propres sigma_1.m / sigma_2.m. Un cas
%       inconnu provoque une erreur (protection contre l'utilisation du
%       sigma d'une autre partie).
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

switch cas

    case "Partie 1 - validation"
        val = 1;

    case {"Partie 1 - Q1.13", "Partie 1 - Q1.14"}
        val = 6;

    otherwise
        error("sigma_1 (Partie I) : cas inconnu ""%s"". Lancez le script depuis le dossier de sa partie.", cas);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                     fin de la fonction
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26
