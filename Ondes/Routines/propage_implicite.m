function [Us, Kinetic, Potential, Times] = propage_implicite(M, K, interpU0, interpU1, dt, niter)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% propage :
% Propage les conditions initiales à partir du propagateur discret saute-mouton.
%
% SYNOPSIS [Us, Kinetic, Potential, Times] = propage(M, K, interpU0, interpU1, dt, niter)
%
% INPUT  * M, K : matrice de masse et de rigidité
%        * interpU0, interpU1 : interpolée en espace des conditions initiales
%        * dt : pas de temps du schéma.
%        * niter : nombre d'itérations
%
% OUTPUT * Us : saolution discrète à tous les pas de temps
%               avec les conditions initiales (matrice Nbpt x niter + 2)
%        * Kinetic, Potential : énergies cinétique et potentielle (vecteur niter)
%        * Times : vecteur temps (vecteur niter)
%
% NOTE (1) On utilise la décomposition de Cholesky pour résoudre les
% sytèmes du type M X = b dans les itérations en temps.
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Calcul de la décomposition de Cholesky de la matrice de masse.
tic
A = M + dt^2*K/4;
cholU = chol(A);
temps_calcul = toc;
fprintf('Temps de calcul (Cholesky) : %.2f s\n', temps_calcul);
% pour calculer l'inverse appliqué à V il suffit d ecrire cholU \ (cholU' \ V);

% Allocation.
Nbpts = length(interpU0);
Us = zeros(Nbpts, niter + 2);
Kinetic = zeros(niter, 1);
Potential = zeros(niter, 1);
Times = zeros(niter, 1);

% Conditions initiales.
Us(:, 1) = interpU0;
Us(:, 2) = interpU0 - 0.5*dt^2*(M\(K*interpU0)) + dt*interpU1;

B1 = 2*(M - 0.25*dt^2*K);
B2 = M + 0.25*dt^2*K;


% Iteriations.
for i = 1:niter
    
    % Calcul des énergies.
    
    Kinetic(i) = 0.5*(Us(:,i+1)' - Us(:,i)')/dt * M * (Us(:,i+1) - Us(:,i))/dt;
    Potential(i) = (Us(:,i+1)' + Us(:,i)') * K * (Us(:,i+1) + Us(:,i)) / 8;
    
    % Calcul de la solution à l'itération suivante par descente remontée.
    
    V = B1*Us(:,i+1) - B2*Us(:,i);
    Us(:,i+2) = cholU \ (cholU' \ V);
    
    Times(i) = i * dt;
end

end

  
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26

