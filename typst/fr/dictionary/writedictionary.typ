#import "nelson_help.typ": *

= writedictionary <dictionary:writedictionary>

Écrit un dictionnaire dans un fichier.

== Syntaxe

- #raw("writedictionary(d, filename)");
- #raw("writedictionary(d, filename, Name, Value)");

== Argument d'entrée

/ d: scalaire : objet dictionnaire configuré.
/ filename: scalaire texte : nom du fichier de destination.

== Description

#strong[writedictionary(d, filename)]; écrit le dictionnaire configuré #strong[d]; dans un fichier JSON.

 Les clés du dictionnaire sont écrites comme noms de membres de l'objet JSON. Les clés doivent être des scalaires texte, numériques ou logiques. Les valeurs peuvent être des scalaires, tableaux, cellules, structures ou tableaux de structures lorsqu'elles peuvent être représentées comme valeurs JSON.

 #strong[writedictionary(d, filename, Name, Value)]; personnalise l'écriture. Les options supportées sont :

 

- #strong[FileType :]; type de fichier. Les valeurs supportées sont #raw("'auto'"); et #raw("'json'");. Seuls les fichiers dictionnaire JSON sont actuellement supportés.
- #strong[PrettyPrint :]; scalaire logique. Si vrai, écrit un JSON indenté. La valeur par défaut est #raw("true");.
- #strong[PreserveInfAndNaN :]; scalaire logique. Si vrai, écrit les jetons #raw("NaN");, #raw("Infinity"); et #raw("-Infinity"); pour les valeurs numériques non finies. La valeur par défaut est #raw("true");. La persistance MAT et NH5 des variables dictionnaire est gérée par #strong[savemat];\/#strong[loadmat]; et #strong[savenh5];\/#strong[loadnh5];.


== Exemples

Écriture puis lecture d'un dictionnaire JSON.

``````matlab
filename = [tempdir(), 'products.json'];
d = dictionary(["apple", "banana"], [1.2, 2.3]);
writedictionary(d, filename);
r = readdictionary(filename)
``````

Écriture de valeurs hétérogènes.

``````matlab
filename = [tempdir(), 'mixed_dictionary.json'];
d = dictionary(["vector", "data"], {[1 NaN Inf], struct('name', "Nelson")});
writedictionary(d, filename, 'PrettyPrint', false);
r = readdictionary(filename)
``````


== Voir aussi

#nlink(<dictionary:readdictionary>)[readdictionary];, #nlink(<dictionary:dictionary>)[dictionary];, #nlink(<hdf5:savenh5>)[savenh5];, #nlink(<matio:savemat>)[savemat];.

== Historique

#table(
  columns: 2,
  table.header([Version], [Description]),
  [2.0.0], [version initiale],
)

// Auteur: Allan CORNET
