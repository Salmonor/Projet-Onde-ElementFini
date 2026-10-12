% =====================================================
% principal_temporel;
%
% une routine pour la mise en oeuvre des EF P1 Lagrange
% pour :
%
% 1) l'equation suivante des ondes en regime temporel, avec conditions de
% Dirichlet homogene
% | d^2_{tt} u - div(\sigma \grad u)= f,   dans \Omega=\Omega_1 U \Omega_2
% |         u = 0,   sur le bord
%
% avec
% \sigma = | \sigma_1 dans \Omega_1
%          | \sigma_2 dans \Omega_2
%
% =====================================================

%% Reading mesh file and assembling matrices.

meshFilePath = % A COMPLETER
massType = 'Exacte'; % 'Cond'; %  

[Nbpt, Nbtri, Coorneu, Refneu, Numtri, Reftri]=lecture_msh(meshFilePath);

%Assemblage des matrices M et K 
[M, K] = assembleMCondK(Coorneu, Refneu, Numtri, Reftri);


%% Computing CLF condition and effective time step.

% Calcul de la CFL
% A COMPLETER
 
% Calcul du pas de temps.
cfl_factor = 0.95;
dt = cfl_factor * cfl;


%% Computing initial conditions.

interpU0 = zeros(Nbpt, 1);
interpU1 = zeros(Nbpt, 1);
for i = 1:Nbpt
    % A COMPLETER
end


%% Propagating.

Tmax = 3.0;
niter = floor(Tmax / dt) + 1;
[Us, Kinetic, Potential, Times] = propage_cond % A COMPLETER



%% Plots of energy and solution.
ouinon=["oui","non"];
plot_energy = ouinon(2);
plot_interp = ouinon(2);
plot_sol = ouinon(1);
if (strcmp(plot_energy,"oui"))
    figure
    hold on;
    plot(Times, Potential)
    plot(Times, Kinetic)
    plot(Times, Kinetic + Potential)
    xlim([min(Times) max(Times)])
    xlabel('Time')
    ylabel('Energy')
    legend('P', 'K', 'E', 'Location', 'SouthEast')
    
    %solution a l instant final
    affiche(Us(:, end), Numtri, Coorneu);
    %coefficient sigma
    afficheSigma(Numtri, Reftri, Coorneu);
end

%% Interpolation at point.
if (strcmp(plot_interp,"oui"))
    CoordsInterpPnts = [2, 1; 4, 1];
    NbInterpPnts = size(CoordsInterpPnts, 1);

    % Calcul de la matrice des co?fficients d'interpolation.
    interpolationOp = interpTriP1(Coorneu, Numtri, CoordsInterpPnts);

    % A COMPLETER
end

if (strcmp(plot_sol,"oui"))
for Nt=1:niter
    affiche(Us(:, Nt), Numtri, Coorneu);
    pause(1);
    close all;
end

end
  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26

