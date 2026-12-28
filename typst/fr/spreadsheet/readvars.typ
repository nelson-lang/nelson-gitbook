#import "nelson_help.typ": *

= readvars <spreadsheet:readvars>

Créer des variables en lisant les colonnes d'un fichier.

== Syntaxe

- #raw("[Var1, Var2, ..., VarN] = readvars(filename)");
- #raw("[Var1, Var2, ..., VarN] = readvars(filename, opts)");

== Argument d'entrée

/ filename: une chaîne de caractères : un nom de fichier source existant.
/ opts: objet nelson.io.text.DelimitedTextImportOptions

== Argument de sortie

/ Var1, Var2, ..., VarN: les colonnes du fichier, chacune retournée comme une variable distincte.

== Description

#strong[\[Var1, Var2, ..., VarN\] \= readvars(filename)]; crée des variables en important les données orientées colonnes d'un fichier texte ou tableur.

 Chaque colonne du fichier est retournée comme une variable de sortie distincte. Les colonnes de texte sont retournées sous forme de tableau de cellules de vecteurs de caractères, et les colonnes numériques sous forme de vecteur colonne de type #strong[double];, selon les mêmes conventions que #strong[readtable];. Utilisez l'option nom-valeur #strong['TextType']; avec la valeur #strong['string']; pour retourner les colonnes de texte sous forme de tableau #strong[string];.

 Les options nom-valeur acceptées par #strong[readtable];, comme #strong['Range'];, sont transmises. L'utilisation de #strong['Range']; restreint les colonnes et les lignes retournées comme variables.

 Si moins de variables de sortie sont demandées que le nombre de colonnes du fichier, seules les premières colonnes sont retournées. Demander plus de variables de sortie qu'il n'y a de colonnes provoque une erreur.

 #strong[\[Var1, Var2, ..., VarN\] \= readvars(filename, opts)]; utilise les paramètres définis dans l'objet d'options d'import #strong[opts];. Tout argument supplémentaire est transmis à #strong[readtable];.


== Exemple

``````matlab
filename = [tempdir, 'readvars_1.csv']; Names = {'John'; 'Alice'; 'Bob'; 'Diana'}; Age = [28; 34; 22; 30]; Height = [175; 160; 180; 165]; T = table(Names, Age, Height); writetable(T, filename) [N, A, H] = readvars(filename)
``````


== Voir aussi

#nlink(<spreadsheet:readtable>)[readtable];, #nlink(<spreadsheet:readmatrix>)[readmatrix];, #nlink(<spreadsheet:readcell>)[readcell];, #nlink(<spreadsheet:detectImportOptions>)[detectImportOptions];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
