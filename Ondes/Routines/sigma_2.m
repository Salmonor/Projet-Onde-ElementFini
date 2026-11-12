function val = sigma_2(x,y,cas)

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


%% Résolution numérique 1.13

if (strcmp(cas,"Partie 1.1"))
    val = sqrt(3)/2;
end


%% Résolution numérique 1.14

if (strcmp(cas,"Partie 1.2"))
    k = 12;
    val = 0.25*(2 + sin(k*pi*x))*(2 + sin(k*pi*y));
end

%% Partie 2 : cas homogène temporel

if (strcmp(cas,"Partie 2"))
    c = 2;
    val = c^2;
end

%% Partie 3 : simulation numérique d'une lentille

g = 1;
y0 = 1;

if (strcmp(cas,"Partie 3"))
    val = 1 + g*(y-y0)^2;
end


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                     fin de la fonction
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26
