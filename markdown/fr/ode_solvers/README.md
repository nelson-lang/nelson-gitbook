# Résolution d'EDO


    
Le module ODE Solvers fournit des fonctions d'intégration en temps pour les problèmes différentiels explicites, raides et implicites dans Nelson.

    
Il inclut les points d'entrée des solveurs, les wrappers pour équations a retard et problèmes aux limites, la gestion des options, l'interpolation, l'extension des solutions, la détection d'événements et les définitions de problèmes orientées objet.

    
Quand le backend optionnel SUNDIALS est construit, le workflow objet peut aussi sélectionner des valeurs de solveur CVODES et IDAS.

    
Le module vise les expériences numériques, les simulations et les exemples pédagogiques qui demandent une configuration compacte et des objets de résultats reproductibles.

    
Les tutoriels couvrent le choix du solveur, les événements, les tolérances, les matrices de masse, les équations implicites, les équations a retard, les problèmes aux limites, l'interpolation, l'extension, les workflows objet et les états complexes.

    
| Domaine | Entrées principales |
| --- | --- |
| Problèmes a valeur initiale | **ode23**, **ode45**, **ode78**, **ode89**, **ode113**, **ode15s**, **ode15i** |
| Équations a retard et problèmes aux limites | **dde23**, **ddesd**, **ddensd**, **bvp4c**, **bvp5c** |
| Utilitaires | **odeset**, **deval**, **odextend**, **ode**, **odeEvent**, **odeSensitivity** |


  

## Functions

- [workflows EDO](1_ode_workflows.md) - Exemples EDO et interface objet.
- [choix solveur EDO](2_ode_solver_selection.md) - Choisir un solveur EDO.
- [tutoriel evenements edo](3_ode_events_tutorial.md) - Localiser des événements pendant une intégration EDO.
- [tutoriel tolerances edo](4_ode_tolerances_tutorial.md) - Contrôler la précision et les statistiques EDO.
- [tutoriel masse implicite edo](5_ode_mass_implicit_tutorial.md) - Résoudre des problèmes EDO avec matrice de masse ou forme implicite.
- [tutoriel interpolation extension edo](6_ode_interpolation_extension_tutorial.md) - Interpoler et prolonger des solutions EDO.
- [tutoriel objet edo](7_ode_object_workflow_tutorial.md) - Définir et résoudre des problèmes EDO avec des objets.
- [tutoriel edo complexe](8_ode_complex_workflow_tutorial.md) - Résoudre des problèmes EDO objet avec des états complexes.
- [bvp4c](bvp4c.md) - Résout des problèmes aux limites par collocation d'ordre quatre.
- [bvp5c](bvp5c.md) - Résout des problèmes aux limites avec raffinement de maillage.
- [bvpget](bvpget.md) - Récupère une option BVP.
- [bvpinit](bvpinit.md) - Crée une estimation initiale BVP.
- [bvpset](bvpset.md) - Crée ou met à jour des options BVP.
- [bvpxtend](bvpxtend.md) - Étend une estimation de solution BVP.
- [dde23](dde23.md) - Résout des équations a retard constant.
- [ddeget](ddeget.md) - Récupère une option DDE.
- [ddensd](ddensd.md) - Résout des équations a retard neutres.
- [ddesd](ddesd.md) - Résout des équations a temps retardes dépendants de l'état.
- [ddeset](ddeset.md) - Crée ou met à jour des options DDE.
- [decic](decic.md) - Calcule des conditions initiales cohérentes pour les EDO implicites.
- [deval](deval.md) - Évaluer une solution EDO.
- [nelson.ode.ODEResults](nelson.ode.ODEResults.md) - Objet résultat retourné par solve sur un objet ode.
- [nelson.ode.Options](nelson.ode.Options.md) - Classe de base des classes d'options de solveur.
- [nelson.ode.options.CVODESNonstiff](nelson.ode.options.CVODESNonstiff.md) - Objet d'options pour le solveur CVODES Adams optionnel.
- [nelson.ode.options.CVODESStiff](nelson.ode.options.CVODESStiff.md) - Objet d'options pour le solveur CVODES BDF optionnel.
- [nelson.ode.options.IDAS](nelson.ode.options.IDAS.md) - Objet d'options pour le solveur IDAS BDF optionnel.
- [nelson.ode.options.ODE113](nelson.ode.options.ODE113.md) - Objet d'options pour le solveur ode113.
- [nelson.ode.options.ODE15i](nelson.ode.options.ODE15i.md) - Objet d'options pour le solveur ode15i.
- [nelson.ode.options.ODE15s](nelson.ode.options.ODE15s.md) - Objet d'options pour le solveur ode15s.
- [nelson.ode.options.ODE23](nelson.ode.options.ODE23.md) - Objet d'options pour le solveur ode23.
- [nelson.ode.options.ODE23s](nelson.ode.options.ODE23s.md) - Objet d'options pour le solveur ode23s.
- [nelson.ode.options.ODE23t](nelson.ode.options.ODE23t.md) - Objet d'options pour le solveur ode23t.
- [nelson.ode.options.ODE23tb](nelson.ode.options.ODE23tb.md) - Objet d'options pour le solveur ode23tb.
- [nelson.ode.options.ODE45](nelson.ode.options.ODE45.md) - Objet d'options pour le solveur ode45.
- [nelson.ode.options.ODE78](nelson.ode.options.ODE78.md) - Objet d'options pour le solveur ode78.
- [nelson.ode.options.ODE89](nelson.ode.options.ODE89.md) - Objet d'options pour le solveur ode89.
- [ode](ode.md) - Interface objet pour problèmes EDO.
- [ode113](ode113.md) - Entrée de solveur EDO non raide a ordre variable.
- [ode15i](ode15i.md) - Entrée de solveur EDO implicite.
- [ode15s](ode15s.md) - Entrée de solveur EDO raide.
- [ode23](ode23.md) - Solveur EDO non raide bas ordre.
- [ode23s](ode23s.md) - Entrée de solveur EDO raide.
- [ode23t](ode23t.md) - Entrée de solveur EDO moderement raide.
- [ode23tb](ode23tb.md) - Entrée de solveur EDO raide.
- [ode45](ode45.md) - Solveur EDO non raide.
- [ode78](ode78.md) - Solveur EDO non raide haut ordre.
- [ode89](ode89.md) - Solveur EDO non raide haut ordre.
- [odeDelay](odeDelay.md) - Objet de définition des délais pour les workflows EDO.
- [odeEvent](odeEvent.md) - Description d'événement pour le flux objet EDO.
- [odeJacobian](odeJacobian.md) - Description de jacobien pour solveurs EDO.
- [odeMassMatrix](odeMassMatrix.md) - Description de matrice de masse pour solveurs EDO.
- [odeSensitivity](odeSensitivity.md) - Objet de définition des sensibilités pour les workflows EDO.
- [odeexamples](odeexamples.md) - Point d'entrée des exemples EDO.
- [odeget](odeget.md) - Lire une option EDO.
- [odephas2](odephas2.md) - Fonction de sortie EDO pour portrait de phase 2D.
- [odephas3](odephas3.md) - Fonction de sortie EDO pour portrait de phase 3D.
- [odeplot](odeplot.md) - Fonction de sortie EDO pour le trace de solution.
- [odeprint](odeprint.md) - Fonction de sortie EDO pour la console.
- [odeset](odeset.md) - Créer ou modifier des options EDO.
- [odextend](odextend.md) - Prolonger une solution EDO.

