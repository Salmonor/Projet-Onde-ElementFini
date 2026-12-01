function val = f(x, y, cas)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% f :                           *** PARTIE I - Problème stationnaire ***
%
% Evaluation de la fonction second membre (source acoustique).
%
% SYNOPSIS val = f(x, y, cas)
%
% INPUT * x, y : les 2 coordonnees du point ou on veut evaluer la fonction
%                (scalaires ou vecteurs de meme taille).
%       * cas  : cas traite (chaine de caracteres)
%                  "Partie 1 - validation" -> f associee a la solution exacte
%                                             u(x,y) = sin(pi x) sin(pi y / 2)
%                  "Partie 1 - Q1.13" / "Partie 1 - Q1.14"
%                                          -> f(x,y) = 600 exp(-((2x-9)/7.2)^2 - ((y-1)/0.8)^2)
%
% OUTPUT - val : valeur de la fonction sur ce(s) point(s).
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

switch cas

    case "Partie 1 - validation"
        % Validation du code avec sigma = 1 : f = u - Laplacien(u)
        X = pi*x;
        Y = pi*y/2;
        u = sin(X).*sin(Y);
        val = u * (1 + pi^2 + pi^2/4);

    case {"Partie 1 - Q1.13", "Partie 1 - Q1.14"}
        % Résolution numérique : source gaussienne centrée en (4.5, 1)
        X = (2*x - 9)/7.2;
        Y = (y - 1)/0.8;
        val = 600*exp(-X.^2 - Y.^2);

    otherwise
        error("f (Partie I) : cas inconnu ""%s"".", cas);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26
