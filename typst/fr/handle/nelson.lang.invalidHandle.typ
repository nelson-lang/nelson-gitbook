#import "nelson_help.typ": *

= nelson.lang.invalidHandle <handle:nelson.lang.invalidHandle>

Créer un handle invalide avec une classe handle donnée.

== Syntaxe

- #raw("h = nelson.lang.invalidHandle(classname)");
- #raw("h = nelson.lang.invalidHandle(classname, n)");
- #raw("h = nelson.lang.invalidHandle(classname, m, n, ...)");
- #raw("h = nelson.lang.invalidHandle(classname, sz)");

== Argument d'entrée

/ classname: nom d'une classe handle sous forme de vecteur de caractères ou de string scalaire.
/ n, m, sz: dimensions entières positives ou nulles du tableau de handles retourné.

== Argument de sortie

/ h: un scalaire ou tableau de handles invalides dont la classe est #strong[classname];.

== Description

#strong[nelson.lang.invalidHandle]; crée une valeur handle qui possède la classe demandée mais qui n'est pas validé.

 #strong[isvalid(h)]; retourne faux pour chaque élément du résultat.

 Le nom de classe doit identifier une classe classdef handle. Les classes valeur et les noms de classe inconnus provoquent une erreur.

 Sans argument de dimension, le résultat est scalaire. Avec une dimension scalaire numérique #strong[n];, le résultat est #strong[n];-par-#strong[n];. Avec plusieurs dimensions scalaires ou un vecteur numérique #strong[sz];, le résultat a ces dimensions.

 Cette fonction est utile pour les API qui doivent conserver la classe d'une cible handle absente.

 La valeur retournée se comporte comme un tableau de handles pour la classe, la taille, la concaténation avec des tableaux de handles compatibles, et #strong[isvalid];. Aucun objet vivant n'est associé à cette valeur.

 Les handles invalides ne deviennent pas valides ensuite. Pour obtenir un handle vivant, construire un nouvel objet de la même classe.

 Toutes les dimensions doivent être des entiers positifs ou nuls. Un vecteur de dimensions vide crée un tableau de handles vide.

 Une dimension scalaire unique suit la même convention que les constructeurs de tableaux courants: #strong[nelson.lang.invalidHandle(classname, 3)]; retourne un tableau 3-par-3.

 La classe est chargée avant la création du tableau de handles. Les classes handle définies par l'utilisateur et présentes sur le path peuvent donc être utilisées par nom.

 Utiliser #strong[nelson.lang.HandlePlaceholder]; quand aucune classe handle plus spécifique n'est disponible.


== Exemples

Créer un handle placeholder invalide.

``````matlab
h = nelson.lang.invalidHandle('nelson.lang.HandlePlaceholder');
class(h)
isvalid(h)
``````

Créer un tableau de handles invalides.

``````matlab
h = nelson.lang.invalidHandle('nelson.lang.HandlePlaceholder', 2, 3);
size(h)
isvalid(h)
``````

Créer un tableau de handles invalides depuis un vecteur de taille.

``````matlab
h = nelson.lang.invalidHandle("nelson.lang.HandlePlaceholder", [1 4]);
size(h)
class(h)
isvalid(h)
``````

Utiliser une classe handle définie par l'utilisateur.

``````matlab
d = [tempdir(), 'nelson_help_invalid_handle/'];
mkdir(d);
filewrite([d, '/NelsonHelpInvalidHandleTarget.m'], ["classdef NelsonHelpInvalidHandleTarget < handle"; "end"]);
addpath(d);
h = nelson.lang.invalidHandle('NelsonHelpInvalidHandleTarget');
class(h)
isvalid(h)
``````

Refuser un nom de classe valeur.

``````matlab
try
  nelson.lang.invalidHandle('double');
catch exception
  disp(exception.message)
end
``````


== Voir aussi

#nlink(<handle:nelson.lang.WeakReference>)[nelson.lang.WeakReference];, #nlink(<handle:nelson.lang.HandlePlaceholder>)[nelson.lang.HandlePlaceholder];, #nlink(<handle:isvalid>)[isvalid];, #nlink(<types:class>)[class];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
