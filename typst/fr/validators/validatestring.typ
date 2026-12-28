#import "nelson_help.typ": *

= validatestring <validators:validatestring>

Vérifie qu'un texte correspond à une valeur autorisée.

== Syntaxe

- #raw("matched = validatestring(str, validStrings)");
- #raw("matched = validatestring(str, validStrings, argIndex)");
- #raw("matched = validatestring(str, validStrings, funcName)");
- #raw("matched = validatestring(str, validStrings, funcName, varName)");
- #raw("matched = validatestring(str, validStrings, funcName, varName, argIndex)");

== Argument d'entrée

/ str: texte à vérifier, sous forme de vecteur de caractères ou chaîne scalaire.
/ validStrings: valeurs de texte autorisées, sous forme de vecteur de caractères, tableau de chaînes ou cellule de vecteurs de caractères.
/ argIndex: entier positif utilisé dans les messages d'erreur pour indiquer la position de l'argument.
/ funcName: nom de fonction utilisé dans les identifiants d'erreur générés.
/ varName: nom de variable utilisé dans les messages d'erreur générés.

== Argument de sortie

/ matched: valeur trouvée dans #strong[validStrings];. La sortie est une chaîne scalaire si #strong[validStrings]; est un tableau de chaînes ; sinon c'est un vecteur de caractères.

== Description

#strong[validatestring]; accepte les correspondances exactes et les correspondances partielles de début de texte, sans tenir compte de la casse. Les correspondances exactes sont prioritaires.

 Si une seule correspondance partielle existe, cette valeur est renvoyée. Si plusieurs correspondances partielles existent et que toutes les valeurs correspondantes forment une chaîne de sous-chaînes, la valeur la plus courte est renvoyée. Sinon une erreur d'ambiguïté est émise.

 Les messages d'erreur peuvent inclure une position d'argument, un nom de variable et un nom de fonction selon la syntaxe utilisée.


== Exemples

Correspondances exactes et partielles sans tenir compte de la casse.

``````matlab
shape = validatestring('Rect', {'square', 'rectangle', 'triangle'});
direction = validatestring("LEFT", ["left", "right"])
``````

Correspondance la plus courte dans une chaîne de correspondances partielles.

``````matlab
value = validatestring('rig', {'righteously', 'right', 'righteous'})
``````

Utiliser les arguments de contexte pour les erreurs générées.

``````matlab
units = {'cm', 'm', 'in', 'ft'};
choice = validatestring('CM', units, 'findArea', 'units', 4)
``````


== Voir aussi

#nlink(<validators:validateattributes>)[validateattributes];, #nlink(<validators:inputParser>)[inputParser];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [1.0.0], [version initiale],
)

// Auteur: Allan CORNET
