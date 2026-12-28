#import "nelson_help.typ": *

= mexCallMATLAB <mex:mexCallMATLAB>

Appelle une fonction NELSON

== Syntaxe

- #raw("#include \"mex.h\"");
- #raw("int mexCallMATLAB(int nlhs, mxArray *plhs[], int nrhs, mxArray *prhs[], const char *command_name);");

== Argument d'entrée

/ nlhs: nombre d'arguments de sortie souhaités.
/ plhs: pointeur vers un tableau de mxArray (sortie).
/ nrhs: nombre d'arguments d'entrée souhaités.
/ prhs: pointeur vers un tableau de mxArray (entrée).
/ command\_name: chaîne de caractères contenant le nom de la fonction NELSON appelée.

== Argument de sortie

/ valeur retournée: 0 si l'appel réussit, et une valeur non nulle en cas d'échec.

== Description

#strong[mexCallMATLAB]; appelle une fonction NELSON.

 Par défaut, une erreur dans la fonction appelée arrête la fonction MEX et rend le contrôle à Nelson.

 Après #strong[mexSetTrapFlag(1)];, mexCallMATLAB renvoie une valeur non nulle à la place. Ce réglage dure jusqu'à la fin de l'appel de la fonction MEX.


== Exemple

``````matlab
edit([modulepath('mex', 'tests'), '/test_mexCallMATLAB.m'])
``````


== Voir aussi

#nlink(<core:eval>)[eval];, #nlink(<mex:mexCallMATLABWithTrap>)[mexCallMATLABWithTrap];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
