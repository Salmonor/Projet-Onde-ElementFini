% =====================================================
% principal_CFL;
%
% une routine permettant d'évaluer la dépendance de la condition CFL
% en fonction du pas de maillage
%
% =====================================================

%% Definition of mesh files and associated mesh steps.

meshFilePath = [ 'geomCarre.geo' , 'geomCarre - 0.01.geo' , 'geomCarre - Copie 0.05.geo' , 'geomCarre - Copie 0.005.geo'
    ];

steps = [0.1 , 0.01 , 0.05 , 0.005
    ];


%% Computing CFL for every meshes.

nbMesh = length(steps);
if nbMesh ~= length(meshFilePath)
    error('Number of mesh files and number of steps differ.');
end

% Allocation.
cfl = zeros(nbMesh, 1);

% Boucle sur les maillages.
for i=1:nbMesh
    
    [Nbpt, Nbtri, Coorneu, Refneu, Numtri, Reftri] = lecture_msh(meshFilePath(i));
    
    % Assemblage de M et K et calcul de la CFL.
    % A COMPLETER
end


%% Affichage de la cfl en fonction de h.

% A COMPLETER

  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26


