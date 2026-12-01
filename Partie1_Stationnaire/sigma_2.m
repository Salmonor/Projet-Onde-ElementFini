function val = sigma_2(x, y, cas)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% sigma_2 :                     *** PARTIE I - Problème stationnaire ***
%
% Evaluation du coefficient sigma dans Omega_2 = ]4.5;9[ x ]0;2[.
%
% SYNOPSIS val = sigma_2(x, y, cas)
%
% INPUT * x, y : les 2 coordonnees du point ou on veut evaluer la fonction.
%       * cas  : cas traite (chaine de caracteres)
%                  "Partie 1 - validation" -> sigma_2 = 1            (Q1.10 - Q1.12)
%                  "Partie 1 - Q1.13"      -> sigma_2 = sqrt(3)/2    (Q1.13)
%                  "Partie 1 - Q1.14"      -> sigma_2 = sigma_var    (Q1.14)
%                     sigma_var(x,y) = 1/4 (2 + sin(k pi x)) (2 + sin(k pi y))
%                     avec k = 4, 8 ou 12 (choisir k ci-dessous)
%
% OUTPUT - val : valeur de sigma_2 au point (x, y).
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

    case "Partie 1 - Q1.13"
        val = sqrt(3)/2;

    case "Partie 1 - Q1.14"
        k = 12;   % 4, 8 ou 12 (figures Res_num_Q1_14_*(k).png)
        val = 0.25*(2 + sin(k*pi*x)).*(2 + sin(k*pi*y));

    otherwise
        error("sigma_2 (Partie I) : cas inconnu ""%s"". Lancez le script depuis le dossier de sa partie.", cas);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                     fin de la fonction
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26
