#import "nelson_help.typ": *

= xlsread <spreadsheet:xlsread>

Lire les données d'un fichier tableur Open XML.

== Syntaxe

- #raw("num = xlsread(filename)");
- #raw("num = xlsread(filename, sheet)");
- #raw("num = xlsread(filename, sheet, range)");
- #raw("[num, txt, raw] = xlsread(...)");

== Argument d'entrée

/ filename: une chaîne : nom de fichier .xlsx.
/ sheet: nom de feuille ou indice de feuille positif.
/ range: plage en notation A1, par exemple 'A1' ou 'A1:C4'.

== Argument de sortie

/ num: matrice numérique. Les cellules texte donnent NaN.
/ txt: cellule contenant les valeurs texte.
/ raw: cellule contenant les valeurs importées.

== Description

#strong[xlsread]; importe les données de fichiers .xlsx avec le backend Open XML.


== Exemple

Lire une plage numérique.

``````matlab
filename = [tempdir(), 'xlsread_example.xlsx']; xlswrite(filename, [1 2; 3 4], 'Data', 'B2'); [num, txt, raw] = xlsread(filename, 'Data', 'B2:C3')
``````


== Voir aussi

#nlink(<spreadsheet:xlswrite>)[xlswrite];, #nlink(<spreadsheet:xlsfinfo>)[xlsfinfo];, #nlink(<spreadsheet:readmatrix>)[readmatrix];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [support .xlsx Open XML ajouté.],
)

// Auteur: Allan CORNET
