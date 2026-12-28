# matfile

Charge et sauvegarde des parties de variables d'un fichier MAT.

## 📝 Syntaxe

- m = matfile(filename)
- m = matfile(filename, 'Writable', isWritable)
- value = m.name
- value = m.name(i1, ..., iN)
- m.name = value
- m.name(i1, ..., iN) = value
- sz = size(m, name)
- [d1, ..., dN] = size(m, name)
- d = size(m, name, dim)
- names = who(m, pattern1, ..., patternN)
- info = whos(m, pattern1, ..., patternN)

## 📥 Argument d'entrée

- filename - vecteur de caractères ou chaîne scalaire : nom du fichier MAT. Sans extension, <code>.mat</code> est ajouté. Un nom relatif est cherché dans le dossier courant, puis dans le chemin de recherche.
- isWritable - scalaire logique : autorise ou interdit la sauvegarde par l'objet. Par défaut <code>false</code> pour un fichier existant et <code>true</code> pour un nouveau fichier.
- i1, ..., iN - un indice par dimension : un entier positif, un intervalle croissant à pas constant comme <code>10:2:50</code>, ou <code>:</code>.
- pattern1, ..., patternN - noms de variables, avec le joker <code>*</code>, ou <code>'-regexp'</code> suivi d'expressions régulières.

## 📤 Argument de sortie

- m - objet handle <b>nelson.io.MatFile</b> connecté au fichier.

## 📄 Description


<b>matfile</b> crée un objet connecté à un fichier MAT. Aucune donnée n'est lue à la création de l'objet. Les variables du fichier sont accessibles avec la syntaxe point, comme les champs d'une structure. 

<b>m.name</b> charge la variable entière. <b>m.name(i1, ..., iN)</b> charge seulement le bloc sélectionné. Sur les fichiers MAT version 7.3, les variables numériques et logiques sont lues directement dans le fichier : un bloc d'une grande variable est lu sans charger la variable. Les autres classes, et les fichiers de versions plus anciennes, chargent la variable entière avant de l'indexer ; les versions anciennes émettent aussi l'avertissement <b>Nelson:matfile:wholeVariableLoad</b>. 

<b>m.name = value</b> ajoute ou remplace une variable. <b>m.name(i1, ..., iN) = value</b> modifie un bloc. Sur les fichiers MAT version 7.3, un bloc à l'intérieur d'une variable numérique, caractère ou logique est écrit sur place. Un bloc hors de la taille courante agrandit la variable, complétée par des zéros. Une nouvelle variable est créée avec la classe de la valeur affectée. <b>m.name(i1, ..., iN) = []</b> supprime les éléments sélectionnés. 

Si le fichier n'existe pas, il est créé au format MAT version 7.3 lors de la première affectation. 

L'objet a une propriété, <b>Properties</b>, avec deux champs : 

- <b>Properties.Source :</b> chemin complet du fichier MAT (lecture seule). 
- <b>Properties.Writable :</b> scalaire logique, indique si les affectations sont autorisées. 

Règles des indices : 

- Donner un indice pour chaque dimension : l'indexation linéaire n'est pas supportée. 
- Seule l'indexation <code>()</code> est supportée, avec des indices numériques. Les intervalles doivent croître à pas constant. 
- Utiliser <code>end</code> dans un indice charge la variable entière. Utiliser <b>size(m, name)</b> pour obtenir la taille sans charger les données. 
- La valeur affectée doit avoir la classe de la variable, ou une autre classe flottante pour une variable flottante, ou une autre classe entière pour une variable entière. Une valeur complexe ne peut pas être affectée dans une variable réelle. 
- Un bloc d'une variable creuse peut être lu mais pas affecté. 
- Les tableaux de chaînes, les handles de fonctions et les objets se chargent ou se sauvegardent seulement en entier. 

<b>size</b>, <b>who</b> et <b>whos</b> inspectent le fichier sans charger les variables. Les appeler avec la syntaxe fonction, par exemple <code>size(m, 'x')</code>.

## 📚 Bibliographie

Remerciements à la bibliothèque MATIO (http://sourceforge.net/projects/matio/).

## 💡 Exemples

Sauvegarder des blocs d'une variable, puis en charger une partie.

```matlab
filename = [tempname(), '.mat'];
m = matfile(filename)
m.savedVar(81:100, 81:100) = magic(20);
[nrows, ncols] = size(m, 'savedVar')
loadVar = m.savedVar(nrows - 19:nrows, 86:95)
```
Moyenne de chaque colonne sans charger la variable entière.

```matlab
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
```
Autoriser l'écriture dans un fichier existant.

```matlab
filename = [tempname(), '.mat'];
x = magic(4);
savemat(filename, 'x', '-v7.3');
m = matfile(filename);
m.Properties.Writable = true;
m.x(2, :) = [0 0 0 0];
m.y = 'new variable';
whos(m)
```


## 🔗 Voir aussi

[loadmat](../matio/loadmat.md), [savemat](../matio/savemat.md), [whosmat](../matio/whosmat.md), [whomat](../matio/whomat.md), [nh5file](../hdf5/nh5file.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
