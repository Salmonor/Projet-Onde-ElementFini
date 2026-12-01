% =====================================================
% principal_CFL;   (Partie II - Q2.7)
%
% une routine permettant d'évaluer la dépendance de la condition CFL
% en fonction du pas de maillage
%
% =====================================================

%% Definition of mesh files and associated mesh steps.

meshFilePath = ["geomRect_002.msh", "geomRect_005.msh", "geomRect_01.msh", "geomRect_02.msh"
    ];

steps = [0.02,0.05,0.1,0.2
    ];

% Milieu homogène sigma = c^2 = 4 (cf. sigma_1.m / sigma_2.m de la Partie II)
cas = "Partie 2 - homogene";


%% Computing CFL for every meshes.

nbMesh = length(steps);
if nbMesh ~= length(meshFilePath)
    error('Number of mesh files and number of steps differ.');
end

% Allocation.
cfl = zeros(nbMesh, 1);

% Boucle sur les maillages.
for i=1:nbMesh
    
    [Nbpt, Nbtri, Coorneu, Refneu, Numtri, Reftri] = lecture_msh(fullfile('maillages', meshFilePath(i)));
    
    % Assemblage de M et K et calcul de la CFL.
    
    [MCond, K] = assembleMCondK(Coorneu, Refneu, Numtri, Reftri, cas);
    lambda_max = eigs(K, MCond, 1);
    cfl(i) = 2 / sqrt(abs(lambda_max));

end


%% Affichage de la cfl en fonction de h.

figure;
loglog(steps, cfl, 'o-', 'LineWidth', 1.5);
grid on;
xlabel('Pas du maillage h (log(h))');
ylabel('CFL critique (log(CFL))');
title('Dépendance log-log de la condition CFL au pas du maillage');

%% Regression linéaire

pCfl = polyfit(log(steps), log(cfl), 1);
legend(sprintf('pente = %.2f', pCfl(1)), 'Location', 'northwest');


  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26


