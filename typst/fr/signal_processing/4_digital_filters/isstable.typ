#import "../nelson_help.typ": *

= isstable <signal_processing:4_digital_filters.isstable>

Détermine si un filtre numérique ou un modèle est stable.

== Syntaxe

- #raw("tf = isstable(B, A)");
- #raw("tf = isstable(SOS)");
- #raw("tf = isstable(sys)");
- #raw("tf = isstable(sys, 'elem')");

== Argument d'entrée

/ B, A: coefficients du numérateur et du dénominateur d'un filtre numérique : vecteurs numériques.
/ SOS: sections du second ordre d'un filtre numérique : matrice à six colonnes.
/ sys: modèle tf, ss ou zpk, ou tableau de modèles.
/ 'elem': renvoie une valeur pour chaque modèle d'un tableau.

== Argument de sortie

/ tf: valeur logique : true quand le filtre ou le modèle est stable. Avec 'elem', tableau logique de la taille du tableau de modèles.

== Description

#strong[tf \= isstable(B, A)]; et #strong[tf \= isstable(SOS)]; renvoient true quand tous les pôles du filtre numérique sont strictement à l'intérieur du cercle unité. Un filtre sans pôle est stable.

 #strong[tf \= isstable(sys)]; renvoie true quand tous les pôles d'un modèle à temps continu ont une partie réelle négative, ou quand tous les pôles d'un modèle à temps discret ont un module inférieur à 1.

 Pour un tableau de modèles, #strong[isstable(sys)]; est vrai quand tous les modèles sont stables, et #strong[isstable(sys, 'elem')]; teste chaque modèle.

 Un modèle avec des retards internes provoque une erreur.


== Exemples

Filtres numériques

``````matlab
% pôle en 0.5
isstable(1, [1, -0.5])
% pôle en 1.5
isstable(1, [1, -1.5])

``````

Sections du second ordre

``````matlab
isstable([1, 2, 1, 1, -0.5, 0.2; 1, 0, 0, 1, 0.3, 0])

``````

Tableau de modèles

``````matlab
sys = stack(1, zpk([], -2, 1), zpk([], 2, 1));
isstable(sys)
isstable(sys, 'elem')

``````


== Voir aussi

#nlink(<control_system:1_dynamic_system_models.pole>)[pole];, #nlink(<control_system:1_dynamic_system_models.tf>)[tf];, #nlink(<control_system:1_dynamic_system_models.ss>)[ss];, #nlink(<control_system:1_dynamic_system_models.zpk>)[zpk];, #nlink(<signal_processing:4_digital_filters.tf2zp>)[tf2zp];, #nlink(<signal_processing:4_digital_filters.isfir>)[isfir];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
