function val = sigma_1(x, y,cas)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% sigma_1 :
% Evaluation de la fonction sigma_1.
%
% SYNOPSIS val = sigma_1(x,y)
%          
% INPUT * x,y : les 2 coordonnees du point ou on veut evaluer la fonction.
%
% OUTPUT - val: valeur de la fonction sur ce point.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Validation

if (strcmp(cas,"Validation"))
    val = 1;
end


%% Résolution numérique 1.13 - 1.14

if (strcmp(cas,"Partie 1.1")||strcmp(cas,"Partie 1.2"))
    val = 6;
end

%% Partie 2 : cas homogène temporel & Partie 3 : Simulation numérique d'une lentille

if (strcmp(cas,"Partie 2")||strcmp(cas,"Partie 3"))
    c = 2;
    val = c^2;
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                     fin de la fonction
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26
