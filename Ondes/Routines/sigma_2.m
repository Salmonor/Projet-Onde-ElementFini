function val = sigma_2(x,y)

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

%% Résolution numérique 1.13
% val = 1;
% val = sqrt(3)/2;

%% Résolution numérique 1.14

% k = 12;
% val = 0.25*(2 + sin(k*pi*x))*(2 + sin(k*pi*y));

%% Partie 2 : cas homogène temporel

% c = 2;
% val = c^2;

%% Partie 3 : simulation numérique d'une lentille

val = 1 + 0.5*(y-1.5)^2;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                     fin de la fonction
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26
