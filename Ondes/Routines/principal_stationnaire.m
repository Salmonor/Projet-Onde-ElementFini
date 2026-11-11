% =====================================================
% principal_stationnaire;
%
% une routine pour la mise en oeuvre des EF P1 Lagrange
% pour :
%
% 1) l'equation suivante stationnaire, avec conditions de
% Dirichlet homogene
% | u - div(\sigma \grad u)= f,   dans \Omega=\Omega_1 U \Omega_2
% |         u = 0,   sur le bord
%
% avec
% \sigma = | \sigma_1 dans \Omega_1
%          | \sigma_2 dans \Omega_2
%
% =====================================================

% Donnees du probleme.
nom_maillage = 'geomRect_02.msh';
affichage = true; % false; %

% Lecture du maillage et affichage.
[Nbpt, Nbtri, Coorneu, Refneu, Numtri, Reftri] = lecture_msh(nom_maillage);

% Declarations des matrices EF et vecteur second membre.
KK = sparse(Nbpt,Nbpt);
MM = sparse(Nbpt,Nbpt);
FF = zeros(Nbpt,1);

% Boucle d'assemblage.
for l=1:Nbtri

    % Calcul des matrices elementaires du triangle l.
    S1=Coorneu(Numtri(l,1),:);
    S2=Coorneu(Numtri(l,2),:);
    S3=Coorneu(Numtri(l,3),:);

    Kel=matK_elem(S1, S2, S3, Reftri(l));

    Mel=matM_elem(S1, S2, S3);

    % On fait l'assemblage de la matrice globale et du second membre

    for i = 1:3
        I = Numtri(l,i);
        for j = 1:3
            J = Numtri(l,j);
            KK(I,J) = KK(I,J) + Kel(i,j);
            MM(I,J) = MM(I,J) + Mel(i,j);
        end
    end

end

% Calcul du second membre.
FF = f(Coorneu(:,1),Coorneu(:,2));
LL = MM*FF;

% Matrice EF complete.
AA = MM + KK;

% tilde_AA ET tilde_LL SONT LA MATRICE EF ET LE VECTEUR SECOND MEMBRE
% APRES PSEUDO_ELIMINATION 

[tilde_AA, tilde_LL] = elimine(AA, LL, Refneu);

% Résolution du problème par inversion.
UU = tilde_AA \ tilde_LL;
M = max(UU)

% Visualisation de sigma et de la solution.
if affichage
    afficheSigma(Numtri, Reftri, Coorneu);
    affiche(UU, Numtri, Coorneu, sprintf('Stationnaire - %s', nom_maillage));
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        Calcul des erreurs
%                                                        L2 et H1
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26

UU_exact = sin(pi*Coorneu(:,1)) .* sin(pi/2*Coorneu(:,2));   % option A

E = UU - UU_exact;
errL2 = sqrt(E' * MM * E);   % norme L2 discrete (MM exacte : bien)
errH1 = sqrt(E' * KK * E);   % semi-norme H1 (valable car sigma = 1 ici)
fprintf(nom_maillage)
fprintf(' Erreur L2 = %.6e, Erreur H1 = %.6e\n', errL2, errH1) 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26

% ===== Affichage des résultats (calculés via le code précédent pour les 4 maillages)=====
hs     = [0.2 0.1 0.05 0.02];
errsL2 = [6.644778e-02  1.848471e-02  4.917747e-03  8.402395e-04];
errsH1 = [4.331702e-01  1.987246e-01  9.626448e-02  3.827913e-02];

% ===== Trace log-log =====
figure;
loglog(hs, errsL2, 'o-', 'LineWidth', 1.5); hold on;
loglog(hs, errsH1, 's-', 'LineWidth', 1.5);
grid on;
xlabel('h'); ylabel('erreur');

title('Convergence Elem Finis P1 : erreurs en fonction de h');

% ===== Pentes (regression lineaire en log-log) =====
pL2 = polyfit(log(hs), log(errsL2), 1);
pH1 = polyfit(log(hs), log(errsH1), 1);
fprintf('Pente L2 = %.2f (theorie : 2)\n', pL2(1));
fprintf('Pente H1 = %.2f (theorie : 1)\n', pH1(1));

legend(sprintf('||u - u_h||_{L^2}  (pente = %.2f)', pL2(1)),...
    sprintf('|u - u_h|_1  (pente = %.2f)', pH1(1)),'Location', 'northwest');