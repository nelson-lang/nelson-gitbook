#import "../nelson_help.typ": *

= Fcn <nflow_blocks:userdefined.Fcn>


#block-icon(image("Fcn.svg"))

Évalue une expression mathématique restreinte de u, en simulation et dans le code généré.

== Syntaxe

- #raw("Type de bloc : Fcn");

== Argument d'entrée

/ ports d'entrée: 1 port d'entrée (u, double scalaire).

== Argument de sortie

/ ports de sortie: 1 port de sortie (double scalaire).

== Description

Évalue l'expression mathématique #raw("Expr"); avec #raw("u"); (entrée du bloc), #raw("t"); (temps courant), #raw("dt"); (pas) et les variables du diagramme. Le même moteur d'expression sert à la simulation et à la génération de code C\/Rust : les comportements simulé et généré coïncident.

  Grammaire supportée, celle de tous les paramètres de blocs : constantes #raw("pi");, #raw("e");, #raw("inf");, #raw("nan");, #raw("eps");, #raw("true");, #raw("false"); ; fonctions élément par élément #raw("abs, ceil, floor, round, fix, sign, sqrt, exp, log, log10, log2, acos, asin, atan, cos, cosh, sin, sinh, tan, tanh, sinc"); ; fonctions à deux arguments #raw("pow, atan2, min, max, mod, rem, hypot"); ; #raw("clamp(x, lo, hi)"); ; opérateurs #raw("+ - * / \\ ^"); et leurs formes élément par élément #raw(".* ./ .\\ .^");, avec la priorité du langage standard (#raw("2^3^2"); vaut 64, #raw("-2^2"); vaut -4) ; comparaisons #raw("== ~= < <= > >="); et opérateurs logiques #raw("~ & | && ||");, qui donnent 1 ou 0.

 Valeurs tableaux : matrices littérales #raw("[1 2; 3 4]");, plages #raw("a:b"); et #raw("a:s:b");, transposée #raw("'");, et indexation des variables du diagramme #raw("K(i)");, #raw("K(i,j)");, #raw("K(:,j)");, #raw("K(end)"); (indexation linéaire dans l'ordre des colonnes). Une variable utilisée par son nom seul garde sa forme. La valeur de l'expression doit être un scalaire.

 Le texte est vérifié strictement : #raw("%"); commence un commentaire et #raw("..."); continue une ligne, comme dans le langage standard, et tout autre caractère hors de la grammaire (#raw("#");, #raw("$");, une chaîne, #raw("=");...) est une erreur qui donne sa position. La génération de code accepte la partie scalaire de la grammaire (ni matrice littérale, ni plage, ni indexation, ni transposée).

 Pour du code Nelson arbitraire (toute fonction, handles), utilisez le bloc #raw("nelsonFunction"); (simulation uniquement).

 #strong[Paramètres];

 

#table(
  columns: 2,
  table.header([Paramètre], [Valeur par défaut], ),
  [#raw("Expr");], [u], 
)
 #strong[Caractéristiques du bloc];

 

#table(
  columns: 2,
  [Type de bloc], [Fcn], 
  [Famille], [Blocs fonctions utilisateur], 
  [Phases], [INIT, ALGEBRAIC], 
  [Transfert direct], [oui], 
  [Type de signal], [double, scalaire], 
  [Génération de code], [oui (C et Rust)], 
)
 Génération de code : prise en charge pour C et Rust.

 

#source-ref("modules/nflow_blocks/libraries/userdefined/library.json", title: "Manifeste")

 

#source-ref("modules/nflow_blocks/src/cpp/userdefined/Fcn.cpp", title: "Runtime")


== Exemple

Ouvrir la démo des blocs fonction utilisateur (Expression + Nelson Function)

``````matlab
open_system([modulepath('nflow_blocks'), '/examples/workspace/Nelson_Function_Demo.nflow']);
``````


== Voir aussi

#nlink(<nflow_blocks:userdefined.nelsonFunction>)[nelsonFunction];, #nlink(<nflow_blocks:math.Gain>)[Gain];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale (remplace l'ancien bloc de fonction utilisateur, limité à la génération de code ; Fcn simule aussi)],
  [2.0.0], [expressions strictes (un caractère inconnu est une erreur) ; matrices littérales, plages, indexation, transposée, comparaisons et opérateurs logiques ; % commence un commentaire],
)

// Auteur: Allan CORNET
