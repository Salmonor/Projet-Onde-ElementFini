function val = f(x, y, cas)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% f :
% Evaluation de la fonction second membre.
%
% SYNOPSIS val = f(x,y)
%          
% INPUT * x,y : les 2 coordonnees du point ou on veut evaluer la fonction.
%
% OUTPUT - val: valeur de la fonction sur ce point.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%% Validation du code avec sigma = 1 %%%%

if (strcmp(cas,"Validation"))
    X = pi*x;
    Y = pi*y/2;
    u = sin(X).*sin(Y);
    
    val = u * (1+ pi^2 + pi^2/4);
end

%%% Résolution numérique %%%

if (strcmp(cas,"Partie 1.1") || strcmp(cas,"Partie 1.2"))
    X = (2*x - 9)/7.2 ;
    Y = (y-1)/0.8 ;
    
    val = 600*exp(-X.^2 - Y.^2);
end

  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26


