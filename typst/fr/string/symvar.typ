#import "nelson_help.typ": *

= symvar <string:symvar>

Détermine les variables d'une expression.

== Syntaxe

- #raw("v = symvar(expr)");

== Argument d'entrée

/ expr: Expression sous forme de texte (vecteur de caractères, chaîne scalaire) ou handle de fonction.

== Argument de sortie

/ v: Tableau cellule colonne des noms de variables.

== Description

#strong[symvar]; renvoie les noms des variables utilisées dans #strong[expr];, triés par ordre alphabétique et sans doublon.

Les identifiants correspondant a une fonction ou a une primitive (y compris les valeurs spéciales #strong[pi];, #strong[i];, #strong[j];, #strong[eps];, #strong[Inf]; et #strong[NaN];), les mots clés du langage et les noms d'accès à un champ ne sont pas considérés comme des variables.


== Exemple

``````matlab
v = symvar('sin(x) + a*y')
``````


== Voir aussi

#nlink(<string:vectorize>)[vectorize];, #nlink(<function_handle:func2str>)[func2str];, #nlink(<interpreter:iskeyword>)[iskeyword];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [initial version],
)

// Auteur: Allan CORNET
