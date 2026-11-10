% =====================================================
% principal_CFL;
%
% une routine permettant d'évaluer la dépendance de la condition CFL
% en fonction du pas de maillage
%
% =====================================================

%% Definition of mesh files and associated mesh steps.

meshFilePath = [ 
    "geomRect_002.msh";
    "geomRect_005.msh";
    "geomRect_01.msh";
    "geomRect_02.msh"
    ];

steps = [
    0.02;
    0.05
    0.1;
    0.2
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
    
    [Mcond,K] = assembleMCondK(Coorneu,Refneu,Numtri,Reftri);
    
    lambda_max = eigs(K, Mcond, 1, 'largestreal');
    cfl(i) = 2 / sqrt(lambda_max);

end


%% Affichage de la cfl en fonction de h.

figure;
loglog(steps, cfl, 'o-', 'LineWidth', 1.5);
grid on;
xlabel('Pas du maillage h');
ylabel('CFL critique');
title('Dépendance de la condition CFL en fonction du maillage');

  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26


