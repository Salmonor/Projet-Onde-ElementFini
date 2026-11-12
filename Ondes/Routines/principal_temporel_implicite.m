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

meshFilePath = 'geomRect_002.msh';
massType = 'Exacte'; % 'Cond'; %  

[Nbpt, Nbtri, Coorneu, Refneu, Numtri, Reftri]=lecture_msh(meshFilePath);

cas = "Partie 2";

%Assemblage des matrices M et K 
tic
[M, K] = assembleMCondK(Coorneu, Refneu, Numtri, Reftri, cas);
temps_calcul = toc;
fprintf('Temps de calcul (assemblage des matrices) : %.2f s\n', temps_calcul);


%% Computing CLF condition and effective time step.

% Calcul de la CFL

lambda_max = eigs(K, M, 1);
cfl = 2 / sqrt(lambda_max);
 
% Calcul du pas de temps.
cfl_factor = 5;
dt = cfl_factor * cfl;


%% Computing initial conditions.

interpU0 = zeros(Nbpt, 1);
interpU1 = zeros(Nbpt, 1);
for i = 1:Nbpt
    x = Coorneu(i,1);
    y = Coorneu(i,2);
    interpU0(i) = exp(-50*((x-3)^2 + (y-1)^2));
    interpU1(i) = 0;
end


%% Propagating.

Tmax = 3;
niter = floor(Tmax / dt) + 1;
tic
[Us, Kinetic, Potential, Times] = propage_implicite(M, K, interpU0, interpU1, dt, niter);
temps_calcul = toc;
fprintf('Temps de calcul (implicite) : %.2f s\n', temps_calcul);


%% Plots of energy and solution.
ouinon=["oui","non"];
plot_energy = ouinon(1);
plot_interp = ouinon(1);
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
    affiche(Us(:, end), Numtri, Coorneu, sprintf("Solution à Tmax = %.2f",Tmax));
    %coefficient sigma
    afficheSigma(Numtri, Reftri, Coorneu,cas);
end

%% Interpolation at point.
if (strcmp(plot_interp,"oui"))
    CoordsInterpPnts = [2, 1; 4, 1; 5.5, 1; 7, 1; 8.5, 1];
    NbInterpPnts = size(CoordsInterpPnts, 1);

    % Calcul de la matrice des coefficients d'interpolation.
    interpolationOp = interpolationP1(Coorneu, Numtri, CoordsInterpPnts);
    U_interp = interpolationOp*Us;

    figure
    hold on;
    
    for i = 1:NbInterpPnts
        plot(Times,U_interp(i,3:end)', 'DisplayName', sprintf("Interpolée en (%.2f,%.2f)",CoordsInterpPnts(i,1),CoordsInterpPnts(i,2)))
    end

    xlim([min(Times) max(Times)])
    xlabel('Temps')
    ylabel("Solution interpolée")
    legend('show');
    title("Evolution temporelle de la solution en certains points")
end

%% Représentation de la solution sous forme de Gif (implémentée à l'aide de Mistral AI)

if (strcmp(plot_sol,"oui"))

    figure
    nomFichier = 'prop_temp_impl.gif';
    umin = min(Us(:));
    umax = max(Us(:));
    pas = max(1, floor(niter/100));
    
    for n = 1:pas:(niter+1)
        trisurf(Numtri, Coorneu(:,1), Coorneu(:,2), Us(:, n), ...
            'EdgeColor', 'none', 'FaceColor', 'interp')
        view(2);
        axis equal tight;
        colorbar
        title(sprintf('t = %.3f s', (n-1)*dt))
        drawnow
    
        [img, cmap] = frame2im(getframe(gcf));
        [img, cmap] = rgb2ind(img, 256);
        if n == 1
            imwrite(img, cmap, nomFichier, 'gif', 'Loopcount', Inf);
        else
            imwrite(img, cmap, nomFichier, 'gif', 'WriteMode', 'append', 'DelayTime', 0.05);
        end
    end

end
  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26

