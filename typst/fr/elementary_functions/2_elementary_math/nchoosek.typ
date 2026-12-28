#import "../nelson_help.typ": *

= nchoosek <elementary_functions:2_elementary_math.nchoosek>

Coefficient binomial ou combinaisons.

== Syntaxe

- #raw("c = nchoosek(n, k)");
- #raw("C = nchoosek(v, k)");

== Argument d'entrée

/ n: scalaire entier positif ou nul : nombre de choix disponibles.
/ v: vecteur contenant les éléments disponibles.
/ k: scalaire entier positif ou nul : nombre d'éléments sélectionnés.

== Argument de sortie

/ c: coefficient binomial lorsque la première entrée est un scalaire.
/ C: matrice dont les lignes contiennent les combinaisons de k éléments de v.

== Description

nchoosek(n, k) renvoie le coefficient binomial pour un scalaire entier positif ou nul n.

 nchoosek(v, k) renvoie une matrice contenant toutes les combinaisons de k éléments du vecteur v.


== Fonction(s) utilisée(s)

factorial

== Exemple

Calculer un coefficient binomial et toutes les combinaisons de deux éléments d'un vecteur.

``````matlab
b = nchoosek(5, 2)
C = nchoosek([10 20 30 40], 2)
``````


== Voir aussi

#nlink(<elementary_functions:2_elementary_math.factorial>)[factorial];, #nlink(<data_analysis:prod>)[prod];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
