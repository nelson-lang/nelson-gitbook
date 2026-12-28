# writedictionary

Écrit un dictionnaire dans un fichier.

## 📝 Syntaxe

- writedictionary(d, filename)
- writedictionary(d, filename, Name, Value)

## 📥 Argument d'entrée

- d - scalaire : objet dictionnaire configuré.
- filename - scalaire texte : nom du fichier de destination.

## 📄 Description


<b>writedictionary(d, filename)</b> écrit le dictionnaire configuré <b>d</b> dans un fichier JSON. 

Les clés du dictionnaire sont écrites comme noms de membres de l'objet JSON. Les clés doivent être des scalaires texte, numériques ou logiques. Les valeurs peuvent être des scalaires, tableaux, cellules, structures ou tableaux de structures lorsqu'elles peuvent être représentées comme valeurs JSON. 

<b>writedictionary(d, filename, Name, Value)</b> personnalise l'écriture. Les options supportées sont : 

- <b>FileType :</b> type de fichier. Les valeurs supportées sont <code>'auto'</code> et <code>'json'</code>. Seuls les fichiers dictionnaire JSON sont actuellement supportés. 
- <b>PrettyPrint :</b> scalaire logique. Si vrai, écrit un JSON indenté. La valeur par défaut est <code>true</code>. 
- <b>PreserveInfAndNaN :</b> scalaire logique. Si vrai, écrit les jetons <code>NaN</code>, <code>Infinity</code> et <code>-Infinity</code> pour les valeurs numériques non finies. La valeur par défaut est <code>true</code>. 

La persistance MAT et NH5 des variables dictionnaire est gérée par <b>savemat</b>/<b>loadmat</b> et <b>savenh5</b>/<b>loadnh5</b>.

## 💡 Exemples

Écriture puis lecture d'un dictionnaire JSON.

```matlab
filename = [tempdir(), 'products.json'];
d = dictionary(["apple", "banana"], [1.2, 2.3]);
writedictionary(d, filename);
r = readdictionary(filename)
```
Écriture de valeurs hétérogènes.

```matlab
filename = [tempdir(), 'mixed_dictionary.json'];
d = dictionary(["vector", "data"], {[1 NaN Inf], struct('name', "Nelson")});
writedictionary(d, filename, 'PrettyPrint', false);
r = readdictionary(filename)
```


## 🔗 Voir aussi

[readdictionary](../dictionary/readdictionary.md), [dictionary](../dictionary/dictionary.md), [savenh5](../hdf5/savenh5.md), [savemat](../matio/savemat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
