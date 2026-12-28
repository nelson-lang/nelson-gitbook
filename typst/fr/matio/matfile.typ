#import "nelson_help.typ": *

= matfile <matio:matfile>

Charge et sauvegarde des parties de variables d'un fichier MAT.

== Syntaxe

- #raw("m = matfile(filename)");
- #raw("m = matfile(filename, 'Writable', isWritable)");
- #raw("value = m.name");
- #raw("value = m.name(i1, ..., iN)");
- #raw("m.name = value");
- #raw("m.name(i1, ..., iN) = value");
- #raw("sz = size(m, name)");
- #raw("[d1, ..., dN] = size(m, name)");
- #raw("d = size(m, name, dim)");
- #raw("names = who(m, pattern1, ..., patternN)");
- #raw("info = whos(m, pattern1, ..., patternN)");

== Argument d'entrée

/ filename: vecteur de caractères ou chaîne scalaire : nom du fichier MAT. Sans extension, #raw(".mat"); est ajouté. Un nom relatif est cherché dans le dossier courant, puis dans le chemin de recherche.
/ isWritable: scalaire logique : autorise ou interdit la sauvegarde par l'objet. Par défaut #raw("false"); pour un fichier existant et #raw("true"); pour un nouveau fichier.
/ i1, ..., iN: un indice par dimension : un entier positif, un intervalle croissant à pas constant comme #raw("10:2:50");, ou #raw(":");.
/ pattern1, ..., patternN: noms de variables, avec le joker #raw("*");, ou #raw("'-regexp'"); suivi d'expressions régulières.

== Argument de sortie

/ m: objet handle #strong[nelson.io.MatFile]; connecté au fichier.

== Description

#strong[matfile]; crée un objet connecté à un fichier MAT. Aucune donnée n'est lue à la création de l'objet. Les variables du fichier sont accessibles avec la syntaxe point, comme les champs d'une structure.

 #strong[m.name]; charge la variable entière. #strong[m.name(i1, ..., iN)]; charge seulement le bloc sélectionné. Sur les fichiers MAT version 7.3, les variables numériques et logiques sont lues directement dans le fichier : un bloc d'une grande variable est lu sans charger la variable. Les autres classes, et les fichiers de versions plus anciennes, chargent la variable entière avant de l'indexer ; les versions anciennes émettent aussi l'avertissement #strong[Nelson:matfile:wholeVariableLoad];.

 #strong[m.name \= value]; ajoute ou remplace une variable. #strong[m.name(i1, ..., iN) \= value]; modifie un bloc. Sur les fichiers MAT version 7.3, un bloc à l'intérieur d'une variable numérique, caractère ou logique est écrit sur place. Un bloc hors de la taille courante agrandit la variable, complétée par des zéros. Une nouvelle variable est créée avec la classe de la valeur affectée. #strong[m.name(i1, ..., iN) \= \[\]]; supprime les éléments sélectionnés.

 Si le fichier n'existe pas, il est créé au format MAT version 7.3 lors de la première affectation.

 L'objet a une propriété, #strong[Properties];, avec deux champs :

 

- #strong[Properties.Source :]; chemin complet du fichier MAT (lecture seule).
- #strong[Properties.Writable :]; scalaire logique, indique si les affectations sont autorisées. Règles des indices :

 

- Donner un indice pour chaque dimension : l'indexation linéaire n'est pas supportée.
- Seule l'indexation #raw("()"); est supportée, avec des indices numériques. Les intervalles doivent croître à pas constant.
- Utiliser #raw("end"); dans un indice charge la variable entière. Utiliser #strong[size(m, name)]; pour obtenir la taille sans charger les données.
- La valeur affectée doit avoir la classe de la variable, ou une autre classe flottante pour une variable flottante, ou une autre classe entière pour une variable entière. Une valeur complexe ne peut pas être affectée dans une variable réelle.
- Un bloc d'une variable creuse peut être lu mais pas affecté.
- Les tableaux de chaînes, les handles de fonctions et les objets se chargent ou se sauvegardent seulement en entier. #strong[size];, #strong[who]; et #strong[whos]; inspectent le fichier sans charger les variables. Les appeler avec la syntaxe fonction, par exemple #raw("size(m, 'x')");.


== Bibliographie

Remerciements à la bibliothèque MATIO (http:\/\/sourceforge.net\/projects\/matio\/).

== Exemples

Sauvegarder des blocs d'une variable, puis en charger une partie.

``````matlab
filename = [tempname(), '.mat'];
m = matfile(filename)
m.savedVar(81:100, 81:100) = magic(20);
[nrows, ncols] = size(m, 'savedVar')
loadVar = m.savedVar(nrows - 19:nrows, 86:95)
``````

Moyenne de chaque colonne sans charger la variable entière.

``````matlab
filename = [tempname(), '.mat'];
stocks = rand(1000, 4);
savemat(filename, 'stocks', '-v7.3');
m = matfile(filename);
[nrows, ncols] = size(m, 'stocks');
avgs = zeros(1, ncols);
for k = 1:ncols
  avgs(k) = mean(m.stocks(:, k));
end
avgs
``````

Autoriser l'écriture dans un fichier existant.

``````matlab
filename = [tempname(), '.mat'];
x = magic(4);
savemat(filename, 'x', '-v7.3');
m = matfile(filename);
m.Properties.Writable = true;
m.x(2, :) = [0 0 0 0];
m.y = 'new variable';
whos(m)
``````


== Voir aussi

#nlink(<matio:loadmat>)[loadmat];, #nlink(<matio:savemat>)[savemat];, #nlink(<matio:whosmat>)[whosmat];, #nlink(<matio:whomat>)[whomat];, #nlink(<hdf5:nh5file>)[nh5file];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
