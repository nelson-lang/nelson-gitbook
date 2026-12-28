#import "nelson_help.typ": *

= eps <constructors_functions:eps>

Crée un epsilon (précision machine)

== Syntaxe

- #raw("d = eps");
- #raw("d = eps(X)");
- #raw("d = eps('double')");
- #raw("d = eps('single')");
- #raw("d = eps('like', p)");

== Argument d'entrée

/ X: un tableau double ou single (réel ou complexe, plein ou creux).
/ p: un tableau dont la classe, la complexité et le caractère creux sont repris par le résultat.

== Argument de sortie

/ d: un double ou single : l'écart entre nombres flottants.

== Description

#strong[eps]; retourne la précision machine 2^(-52) pour double et 2^(-23) pour single.

 eps(Inf), eps(-Inf) et eps(NaN) retournent NaN.

 #strong[eps(X)]; renvoie, élément par élément, la distance entre #strong[abs(X)]; et le nombre suivant de même classe ; le résultat est réel et plein, de la taille de #strong[X];.

 #strong[eps('like', p)]; renvoie la valeur pour la classe de #strong[p]; ; un #strong[p]; complexe ou creux donne un résultat complexe ou creux.


== Exemples

``````matlab
eps
``````

``````matlab
eps('double')
``````

``````matlab
eps('single')
``````


== Voir aussi

#nlink(<double:double>)[double];, #nlink(<single:single>)[single];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
  [2.0.0], [eps(X) sur les tableaux et forme 'like' ajoutés.],
)

// Auteur: Allan CORNET
