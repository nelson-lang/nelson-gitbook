# Fonctions de système de contrôle


    
Le module Système de Contrôle fournit des algorithmes et des outils pour concevoir, analyser et ajuster des systèmes de contrôle linéaires dans Nelson.

    
Il prend en charge les modèles d'espace d'état et de fonction de transfert, les transformations de système entre temps continu et discret, et le calcul des pôles, zéros et réponses en fréquence.

    
Le module comprend également des fonctionnalités pour l'équilibrage des systèmes, l'analyse de contrôlabilité et d'observabilité, la conception de régulateurs et d'estimateurs, et la simulation des réponses des systèmes dynamiques.

    
Ces outils permettent une modélisation, une analyse et un contrôle robustes des systèmes dynamiques linéaires pour les applications d'ingénierie et de recherche.

  

## Modèles de systèmes dynamiques


    
Fonctions pour créer, inspecter et réduire des modèles de systèmes dynamiques.

  

### Functions

- [balreal](1_dynamic_system_models/balreal.md) - Équilibrage basé sur le Gramien des réalisations d'espace d'état.
- [chgFreqUnit](1_dynamic_system_models/chgFreqUnit.md) - Change l'unité de fréquence d'une réponse en fréquence.
- [drss](1_dynamic_system_models/drss.md) - Modèle d'état stable aléatoire à temps discret.
- [dss](1_dynamic_system_models/dss.md) - Modèle d'état descripteur.
- [fcat](1_dynamic_system_models/fcat.md) - Réunit les fréquences de plusieurs réponses.
- [fdel](1_dynamic_system_models/fdel.md) - Retire des fréquences d'une réponse en fréquence.
- [fnorm](1_dynamic_system_models/fnorm.md) - Norme d'une réponse en fréquence à chaque fréquence.
- [frd](1_dynamic_system_models/frd.md) - Modèle de réponse en fréquence.
- [frdata](1_dynamic_system_models/frdata.md) - Données d'un modèle de réponse en fréquence.
- [fselect](1_dynamic_system_models/fselect.md) - Garde certaines fréquences d'une réponse en fréquence.
- [hasInternalDelay](1_dynamic_system_models/hasInternalDelay.md) - Vérifie si un modèle a des retards internes.
- [hasdelay](1_dynamic_system_models/hasdelay.md) - Vérifie si un modèle a des retards.
- [interp](1_dynamic_system_models/interp.md) - Estime une réponse en fréquence à d'autres fréquences.
- [isct](1_dynamic_system_models/isct.md) - Vérifie si le modèle dynamique est en temps continu.
- [isdt](1_dynamic_system_models/isdt.md) - Vérifie si le modèle dynamique est en temps discret.
- [islti](1_dynamic_system_models/islti.md) - Vérifie si la variable est un modèle linéaire de type tf, ss ou zpk.
- [isproper](1_dynamic_system_models/isproper.md) - Vérifie si un modèle est propre.
- [issiso](1_dynamic_system_models/issiso.md) - Vérifie si le modèle dynamique est mono-entrée mono-sortie.
- [isstatic](1_dynamic_system_models/isstatic.md) - Vérifie si le modèle est statique ou dynamique.
- [minreal](1_dynamic_system_models/minreal.md) - Réalisation minimale ou annulation pôle‑zéro.
- [nmodels](1_dynamic_system_models/nmodels.md) - Nombre de modèles.
- [order](1_dynamic_system_models/order.md) - Nombre d'états d'un modèle.
- [pole](1_dynamic_system_models/pole.md) - Pôles d'un système dynamique.
- [repsys](1_dynamic_system_models/repsys.md) - Répète un modèle.
- [rss](1_dynamic_system_models/rss.md) - Modèle d'état stable aléatoire à temps continu.
- [ss](1_dynamic_system_models/ss.md) - Modèle en espace d'état.
- [ssdata](1_dynamic_system_models/ssdata.md) - Accède aux données d'un modèle en espace d'état.
- [stack](1_dynamic_system_models/stack.md) - Tableau de modèles.
- [tf](1_dynamic_system_models/tf.md) - Construit un modèle de fonction de transfert.
- [tfdata](1_dynamic_system_models/tfdata.md) - Accède aux données d'un modèle en fonction de transfert.
- [totaldelay](1_dynamic_system_models/totaldelay.md) - Retard total entre chaque entrée et chaque sortie.
- [tzero](1_dynamic_system_models/tzero.md) - Zéros invariants d'un système linéaire.
- [zero](1_dynamic_system_models/zero.md) - Zéros et gain d'un système SISO.
- [zpk](1_dynamic_system_models/zpk.md) - Construit un modèle zéros-pôles-gain.
- [zpkdata](1_dynamic_system_models/zpkdata.md) - Accède aux données d'un modèle zéros-pôles-gain.

## Conversion et interconnexion de modèles


    
Fonctions pour conversion, composition, sélection et interconnexion de modèles.

  

### Functions

- [abcdchk](2_model_conversion_interconnection/abcdchk.md) - Vérifie la compatibilité dimensionnelle des matrices A, B, C et D.
- [absorbDelay](2_model_conversion_interconnection/absorbDelay.md) - Remplace les retards.
- [append](2_model_conversion_interconnection/append.md) - Ajoute les entrées et sorties des deux modèles.
- [augstate](2_model_conversion_interconnection/augstate.md) - Ajoute le vecteur d'état au vecteur de sortie.
- [c2d](2_model_conversion_interconnection/c2d.md) - Convertit le modèle du temps continu au temps discret.
- [c2dOptions](2_model_conversion_interconnection/c2dOptions.md) - Options de la conversion du temps continu au temps discret.
- [d2c](2_model_conversion_interconnection/d2c.md) - Convertit un modèle du temps discret au temps continu.
- [feedback](2_model_conversion_interconnection/feedback.md) - Connexion en boucle fermée de plusieurs modèles.
- [gensig](2_model_conversion_interconnection/gensig.md) - Génère des signaux de test (carré, impulsion, bruit, ...).
- [getDelayModel](2_model_conversion_interconnection/getDelayModel.md) - Sépare les retards internes d'un modèle.
- [pade](2_model_conversion_interconnection/pade.md) - Approximation rationnelle des retards.
- [padecoef](2_model_conversion_interconnection/padecoef.md) - Calcule l'approximation de Padé des délais temporels.
- [parallel](2_model_conversion_interconnection/parallel.md) - Connexion parallèle de deux modèles.
- [series](2_model_conversion_interconnection/series.md) - Connexion en série de deux modèles.
- [setDelayModel](2_model_conversion_interconnection/setDelayModel.md) - Crée un modèle avec des retards internes.
- [ss2tf](2_model_conversion_interconnection/ss2tf.md) - Convertit une représentation état-espace en fonction de transfert.
- [ssdelete](2_model_conversion_interconnection/ssdelete.md) - Supprime des entrées, sorties et états d'un système en espace d'état.
- [ssselect](2_model_conversion_interconnection/ssselect.md) - Extraire un sous-système d'un système plus grand.
- [tf2ss](2_model_conversion_interconnection/tf2ss.md) - Convertit les paramètres d'un filtre en fonction de transfert en forme état-espace.
- [zpk2tf](2_model_conversion_interconnection/zpk2tf.md) - Convertit un modèle zéros-pôles-gain en fonction de transfert.

## Analyse linéaire


    
Fonctions pour analyse temporelle, fréquentielle et réponse de modèles.

  

### Functions

- [allmargin](3_linear_analysis/allmargin.md) - Marges de gain, de phase et de retard.
- [bode](3_linear_analysis/bode.md) - Diagramme de Bode de la réponse en fréquence, données de magnitude et de phase.
- [bodeoptions](3_linear_analysis/bodeoptions.md) - Options d'un diagramme de Bode.
- [bodeplot](3_linear_analysis/bodeplot.md) - Diagramme de Bode d'un système LTI SISO avec options de tracé.
- [damp](3_linear_analysis/damp.md) - Fréquence naturelle et rapport d'amortissement.
- [dcgain](3_linear_analysis/dcgain.md) - Gain en basse fréquence (DC) du système LTI.
- [evalfr](3_linear_analysis/evalfr.md) - Évalue la réponse en fréquence à une fréquence donnée.
- [freqresp](3_linear_analysis/freqresp.md) - Réponse en fréquence du système.
- [hsvd](3_linear_analysis/hsvd.md) - Décomposition en valeurs singulières de Hankel.
- [margin](3_linear_analysis/margin.md) - Marges de gain et de phase d'un système LTI SISO.
- [nyquist](3_linear_analysis/nyquist.md) - Diagramme de Nyquist de la réponse en fréquence.
- [pzmap](3_linear_analysis/pzmap.md) - Carte des pôles et des zéros d'un système dynamique.
- [rlocus](3_linear_analysis/rlocus.md) - Lieu des racines d'un modèle SISO.
- [sigma](3_linear_analysis/sigma.md) - Réponse en valeurs singulières d'un modèle LTI.

## Réponses temporelles et fréquentielles


    
Fonctions de simulation et de réponse pour systèmes dynamiques.

  

### Functions

- [impulse](4_time_frequency_response/impulse.md) - Réponse impulsionnelle d'un système dynamique.
- [initial](4_time_frequency_response/initial.md) - Conditions initiales et configurations de simulation.
- [lsim](4_time_frequency_response/lsim.md) - Trace la réponse temporelle simulée d'un système dynamique à des entrées arbitraires.
- [step](4_time_frequency_response/step.md) - Réponse indicielle d'un système dynamique.

## Conception et réglage de commande


    
Fonctions pour conception de contrôleurs, estimateurs et calculs de régulateurs.

  

### Functions

- [acker](5_control_design_tuning/acker.md) - Sélection du gain de placement des pôles utilisant la formule d'Ackermann.
- [are](5_control_design_tuning/are.md) - Solution d'équation algébrique de Riccati.
- [care](5_control_design_tuning/care.md) - Solution de l'équation algébrique de Riccati en temps continu.
- [dare](5_control_design_tuning/dare.md) - Solution de l'équation de Riccati algébrique en temps discret.
- [dlqr](5_control_design_tuning/dlqr.md) - Régulateur de retour d'état linéaire-quadratique (LQ) pour système d'espace d'état en temps discret.
- [kalman](5_control_design_tuning/kalman.md) - Conception d'un filtre de Kalman pour l'estimation d'état.
- [lqe](5_control_design_tuning/lqe.md) - Conception d'un estimateur de Kalman pour systèmes en temps continu.
- [lqed](5_control_design_tuning/lqed.md) - Calcule l'estimateur de Kalman discret basé sur un critère de coût continu.
- [lqr](5_control_design_tuning/lqr.md) - Conception d'un régulateur linéaire-quadratique (LQR).
- [lqry](5_control_design_tuning/lqry.md) - Forme un régulateur LQ (rétroaction d'état) avec pondération sur la sortie.
- [ord2](5_control_design_tuning/ord2.md) - Génère des systèmes du second ordre continus.
- [place](5_control_design_tuning/place.md) - Placement de pôles par retour d'état avec assignation robuste.

## Calculs matriciels


    
Calculs matriciels orientes commande pour analyse en espace d état.

  

### Functions

- [bdschur](6_matrix_computations/bdschur.md) - Factorisation de Schur en blocs diagonaux.
- [cloop](6_matrix_computations/cloop.md) - Connexion en boucle fermée de plusieurs modèles.
- [compreal](6_matrix_computations/compreal.md) - Réalisation compagnon des fonctions de transfert.
- [ctrb](6_matrix_computations/ctrb.md) - Contrôlabilité du modèle d'espace d'état.
- [ctrbf](6_matrix_computations/ctrbf.md) - Calcule la forme escalier de contrôlabilité.
- [dlyap](6_matrix_computations/dlyap.md) - Équations de Lyapunov en temps discret.
- [dsort](6_matrix_computations/dsort.md) - Trie les pôles en temps discret par magnitude.
- [esort](6_matrix_computations/esort.md) - Tri et réordonnancement des valeurs propres.
- [gram](6_matrix_computations/gram.md) - Matrices de Gram d'un système.
- [lyap](6_matrix_computations/lyap.md) - Solution de l'équation de Lyapunov continue.
- [obsv](6_matrix_computations/obsv.md) - Observabilité d'un modèle d'état.
- [obsvf](6_matrix_computations/obsvf.md) - Calcul de la forme en escalier d'observabilité.
- [schord](6_matrix_computations/schord.md) - Ordonne une décomposition de Schur.

