#import "nelson_help.typ": *

= isuniform <data_analysis:isuniform>

Teste si un vecteur est régulièrement espacé.

== Syntaxe

- #raw("tf = isuniform(v)");
- #raw("[tf, step] = isuniform(v)");

== Argument d'entrée

/ v: un vecteur numérique réel ou logique.

== Argument de sortie

/ tf: un scalaire logique : #strong[true]; si le pas est constant aux erreurs d'arrondi près.
/ step: le pas, ou #strong[NaN]; si #strong[v]; n'est pas régulièrement espacé.

== Description

#strong[\[tf, step\] \= isuniform(v)]; renvoie #strong[true]; si les éléments consécutifs de #strong[v]; diffèrent tous de la même quantité, avec une tolérance de quatre fois l'espacement en virgule flottante de la plus grande valeur extrême. Un vecteur de moins de deux éléments, ou contenant #strong[Inf]; ou #strong[NaN];, n'est pas uniforme.

 #strong[step]; garde la classe d'un #strong[v]; en simple précision, et est un double sinon.


== Exemple

``````matlab
[tf, step] = isuniform(0:0.25:1)
isuniform([1 2 4])
``````


== Voir aussi

#nlink(<data_analysis:issorted>)[issorted];, #nlink(<elementary_functions:1_array_creation_shape.linspace>)[linspace];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
