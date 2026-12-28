# readdictionary

Lit un dictionnaire depuis un fichier.

## 📝 Syntaxe

- d = readdictionary(filename)
- d = readdictionary(filename, Name, Value)

## 📥 Argument d'entrée

- filename - scalaire texte : nom du fichier source.

## 📤 Argument de sortie

- d - scalaire : objet dictionnaire.

## 📄 Description


<b>d = readdictionary(filename)</b> lit un objet JSON depuis <b>filename</b> et retourne un dictionnaire. 

Les noms des membres de l'objet JSON deviennent des clés string du dictionnaire. Les valeurs sont converties en valeurs Nelson. Les tableaux JSON sont décodés comme cellules colonnes. Si les valeurs JSON ont des types différents ou des tailles non scalaires, le type des valeurs du dictionnaire est <code>cell</code>. 

<b>d = readdictionary(filename, Name, Value)</b> personnalise la lecture. Les options supportées sont : 

- <b>FileType :</b> type de fichier. Les valeurs supportées sont <code>'auto'</code> et <code>'json'</code>. Seuls les fichiers dictionnaire JSON sont actuellement supportés. 
- <b>ValueType :</b> type cible utilisé pour convertir les valeurs décodées. 
- <b>AllowTrailingCommas :</b> scalaire logique. Si vrai, les virgules finales dans les objets JSON sont acceptées. La valeur par défaut est <code>true</code>. 
- <b>AllowComments :</b> scalaire logique. Si vrai, les commentaires de style JavaScript sont ignorés avant l'analyse. La valeur par défaut est <code>true</code>. 
- <b>AllowInfAndNaN :</b> scalaire logique. Si vrai, les jetons <code>NaN</code>, <code>Infinity</code>, <code>Inf</code>, <code>-Infinity</code> et <code>-Inf</code> sont acceptés. La valeur par défaut est <code>true</code>. 
- <b>DateLocale :</b> accepte pour compatibilité. 

<b>DictionaryNodeName</b> et <b>DictionarySelector</b> sont acceptés comme noms d'option, mais ils ne sont pas supportés pour les fichiers dictionnaire JSON.

## 💡 Exemples

Lecture d'un dictionnaire écrit en JSON.

```matlab
filename = [tempdir(), 'products.json'];
d = dictionary(["apple", "banana"], [1.2, 2.3]);
writedictionary(d, filename);
r = readdictionary(filename)
```
Lecture avec un type explicite.

```matlab
filename = [tempdir(), 'counts.json'];
filewrite(filename, '{"a": 1, "b": 2}');
d = readdictionary(filename, 'ValueType', 'single')
```


## 🔗 Voir aussi

[writedictionary](../dictionary/writedictionary.md), [dictionary](../dictionary/dictionary.md), [loadnh5](../hdf5/loadnh5.md), [loadmat](../matio/loadmat.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
