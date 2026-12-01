% =====================================================
% principal_stationnaire;   (Partie I - Q1.13 et Q1.14)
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
nom_maillage = 'geomRect_002.msh';
affichage = true; % false; %

% Lecture du maillage et affichage.
[Nbpt, Nbtri, Coorneu, Refneu, Numtri, Reftri] = lecture_msh(fullfile('maillages', nom_maillage));

%% Question 1.13 - sigma constant par morceaux

cas = "Partie 1 - Q1.13";

% Declarations des matrices EF et vecteur second membre.
KK = sparse(Nbpt,Nbpt);
MM = sparse(Nbpt,Nbpt);

% Boucle d'assemblage.
for l=1:Nbtri

    % Calcul des matrices elementaires du triangle l.
    S1=Coorneu(Numtri(l,1),:);
    S2=Coorneu(Numtri(l,2),:);
    S3=Coorneu(Numtri(l,3),:);

    Kel=matK_elem(S1, S2, S3, Reftri(l),cas);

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
FF = f(Coorneu(:,1),Coorneu(:,2),cas);
LL = MM*FF;

% Matrice EF complete.
AA = MM + KK;

% tilde_AA ET tilde_LL SONT LA MATRICE EF ET LE VECTEUR SECOND MEMBRE
% APRES PSEUDO_ELIMINATION 

[tilde_AA, tilde_LL] = elimine(AA, LL, Refneu);

% Résolution du problème par inversion.
UU = tilde_AA \ tilde_LL;

% Visualisation de sigma et de la solution.
if affichage
    afficheSigma(Numtri, Reftri, Coorneu, cas);
    affiche(UU, Numtri, Coorneu, sprintf('Stationnaire (sigma constant par morceaux) - %s', nom_maillage));
end

%% Question 1.14 - sigma_2 variable (k choisi dans sigma_2.m)

cas = "Partie 1 - Q1.14";

% Declarations des matrices EF et vecteur second membre.
KK = sparse(Nbpt,Nbpt);
MM = sparse(Nbpt,Nbpt);

% Boucle d'assemblage.
for l=1:Nbtri

    % Calcul des matrices elementaires du triangle l.
    S1=Coorneu(Numtri(l,1),:);
    S2=Coorneu(Numtri(l,2),:);
    S3=Coorneu(Numtri(l,3),:);

    Kel=matK_elem(S1, S2, S3, Reftri(l),cas);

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
FF = f(Coorneu(:,1),Coorneu(:,2),cas);
LL = MM*FF;

% Matrice EF complete.
AA = MM + KK;

% tilde_AA ET tilde_LL SONT LA MATRICE EF ET LE VECTEUR SECOND MEMBRE
% APRES PSEUDO_ELIMINATION 

[tilde_AA, tilde_LL] = elimine(AA, LL, Refneu);

% Résolution du problème par inversion.
UU = tilde_AA \ tilde_LL;

% Visualisation de sigma et de la solution.
if affichage
    afficheSigma(Numtri, Reftri, Coorneu, cas);
    affiche(UU, Numtri, Coorneu, sprintf('Stationnaire (sigma_2 variable) - %s', nom_maillage));
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                                                        fin de la routine
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%26

