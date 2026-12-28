# nh5file

Charge et sauvegarde des parties de variables d'un fichier .nh5.

## 📝 Syntaxe

- m = nh5file(filename)
- m = nh5file(filename, 'Writable', isWritable)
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

- filename - vecteur de caractères ou chaîne scalaire : nom du fichier .nh5. Sans extension, <code>.nh5</code> est ajouté. Un nom relatif est cherché dans le dossier courant, puis dans le chemin de recherche.
- isWritable - scalaire logique : autorise ou interdit la sauvegarde par l'objet. Par défaut <code>false</code> pour un fichier existant et <code>true</code> pour un nouveau fichier.
- i1, ..., iN - un indice par dimension : un entier positif, un intervalle croissant à pas constant comme <code>10:2:50</code>, ou <code>:</code>.
- pattern1, ..., patternN - noms de variables, avec le joker <code>*</code>, ou <code>'-regexp'</code> suivi d'expressions régulières.

## 📤 Argument de sortie

- m - objet handle <b>nelson.io.Nh5File</b> connecté au fichier.

## 📄 Description


<b>nh5file</b> crée un objet connecté à un fichier .nh5. Aucune donnée n'est lue à la création de l'objet. Les variables du fichier sont accessibles avec la syntaxe point, comme les champs d'une structure. 

<b>m.name</b> charge la variable entière. <b>m.name(i1, ..., iN)</b> charge seulement le bloc sélectionné : les variables numériques, caractères et logiques sont lues directement dans le fichier, un bloc d'une grande variable est donc lu sans charger la variable. Les autres classes chargent la variable entière avant de l'indexer. 

Les variables compressées sont sauvegardées par blocs (chunks) d'au plus 512 Ko, et un bloc ne lit que les chunks qu'il traverse. Les fichiers sauvegardés par des versions plus anciennes gardent chaque variable compressée dans un seul chunk : les blocs sont toujours lus et écrits correctement, mais chaque accès décompresse la variable entière. Sauvegarder à nouveau un tel fichier le découpe en chunks. 

<b>m.name = value</b> ajoute ou remplace une variable. <b>m.name(i1, ..., iN) = value</b> modifie un bloc. Un bloc à l'intérieur d'une variable numérique, caractère ou logique est écrit sur place. Un bloc hors de la taille courante agrandit la variable, complétée par des zéros. Une nouvelle variable est créée avec la classe de la valeur affectée. <b>m.name(i1, ..., iN) = []</b> supprime les éléments sélectionnés. 

Si le fichier n'existe pas, il est créé au format .nh5 lors de la première affectation. 

L'objet a une propriété, <b>Properties</b>, avec deux champs : 

- <b>Properties.Source :</b> chemin complet du fichier .nh5 (lecture seule). 
- <b>Properties.Writable :</b> scalaire logique, indique si les affectations sont autorisées. 

Règles des indices : 

- Donner un indice pour chaque dimension : l'indexation linéaire n'est pas supportée. 
- Seule l'indexation <code>()</code> est supportée, avec des indices numériques. Les intervalles doivent croître à pas constant. 
- Utiliser <code>end</code> dans un indice charge la variable entière. Utiliser <b>size(m, name)</b> pour obtenir la taille sans charger les données. 
- La valeur affectée doit avoir la classe de la variable, ou une autre classe flottante pour une variable flottante, ou une autre classe entière pour une variable entière. Une valeur complexe ne peut pas être affectée dans une variable réelle. 
- Un bloc d'une variable creuse peut être lu mais pas affecté. 
- Les tableaux de chaînes, les handles de fonctions et les objets se chargent ou se sauvegardent seulement en entier. 

<b>size</b>, <b>who</b> et <b>whos</b> inspectent le fichier sans charger les variables. Les appeler avec la syntaxe fonction, par exemple <code>size(m, 'x')</code>.

## 💡 Exemples

Sauvegarder des blocs d'une variable, puis en charger une partie.

```matlab
filename = [tempname(), '.nh5'];
m = nh5file(filename)
m.savedVar(81:100, 81:100) = magic(20);
[nrows, ncols] = size(m, 'savedVar')
loadVar = m.savedVar(nrows - 19:nrows, 86:95)
```
Moyenne de chaque colonne sans charger la variable entière.

```matlab
filename = [tempname(), '.nh5'];
stocks = rand(1000, 4);
savenh5(filename, 'stocks');
m = nh5file(filename);
[nrows, ncols] = size(m, 'stocks');
avgs = zeros(1, ncols);
for k = 1:ncols
  avgs(k) = mean(m.stocks(:, k));
end
avgs
```
Autoriser l'écriture dans un fichier existant.

```matlab
filename = [tempname(), '.nh5'];
x = magic(4);
savenh5(filename, 'x');
m = nh5file(filename);
m.Properties.Writable = true;
m.x(2, :) = [0 0 0 0];
m.y = 'new variable';
whos(m)
```


## 🔗 Voir aussi

[loadnh5](../hdf5/loadnh5.md), [savenh5](../hdf5/savenh5.md), [whosnh5](../hdf5/whosnh5.md), [whonh5](../hdf5/whonh5.md), [matfile](../matio/matfile.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
