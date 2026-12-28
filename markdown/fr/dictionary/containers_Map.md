# containers.Map

Objet qui associe des clés uniques a des valeurs.

## 📝 Syntaxe

- m = containers.Map()
- m = containers.Map(keys, values)
- m = containers.Map('KeyType', keyType, 'ValueType', valueType)

## 📥 Argument d'entrée

- keys - tableau de cellules de vecteurs de caractères, vecteur de caractères, tableau string ou tableau numérique.
- values - scalaire, tableau ou tableau de cellules de valeurs.
- keyType - vecteur de caractères ou scalaire string qui indique le type des clés : char, double, single, int32, uint32, int64 ou uint64.
- valueType - vecteur de caractères ou scalaire string qui indique le type des valeurs : any, char, double, single, int32, uint32, int64, uint64, logical, int8 ou uint8.

## 📤 Argument de sortie

- m - objet scalaire containers.Map.

## 📄 Description


<b>m = containers.Map()</b> crée une map vide avec des clés de type vecteur de caractères et des valeurs de tout type. 

<b>m = containers.Map(keys, values)</b> crée une map scalaire à partir de paires clé-valeur. Les clés sont uniques dans la map obtenue. Si une même clé apparaît plusieurs fois pendant la construction, seule la dernière valeur est conservée. 

Si <b>values</b> est scalaire et que plusieurs clés sont fournies, cette valeur scalaire est affectée à chaque clé. Sinon, le nombre de clés et de valeurs doit correspondre. 

<b>m = containers.Map('KeyType', keyType, 'ValueType', valueType)</b> crée une map vide typée. Les propriétés <b>Count</b>, <b>KeyType</b> et <b>ValueType</b> sont en lecture seule. 

Quand les clés sont fournies sous forme de tableaux logical, int8, uint8, int16 ou uint16, le type de clé déduit est <b>double</b>. 

Les valeurs sont lues avec l'indexation par parenthèses, par exemple <b>m('name')</b>. L'affectation <b>m(key) = value</b> insère une nouvelle entrée ou remplace une valeur existante. La méthode <b>remove</b> supprime des entrées. Une valeur vide n'est acceptée que si le type de valeur est <b>any</b>, ou <b>char</b> pour un texte vide. 

Les méthodes <b>keys</b> et <b>values</b> retournent des tableaux de cellules. La méthode <b>isKey</b> vérifie la présence de clés et accepte une clé scalaire ou un tableau de cellules de clés. 

La valeur d'une clé ne peut pas être indexée directement : <b>m(key)(2)</b> et <b>m.values{1}</b> provoquent une erreur. Placez-la d'abord dans une variable.

## 💡 Exemples

Créer et interroger une map.

```matlab
m = containers.Map({'apple', 'banana'}, [10 20])
m('apple')
m('banana') = 25
isKey(m, {'apple', 'kiwi'})
keys(m)
values(m)
```
Créer une map typée.

```matlab
m = containers.Map('KeyType', 'char', 'ValueType', 'any')
m('payload') = struct('name', 'Nelson', 'value', [1 2 3])
m.Count
m.ValueType
```
Utiliser des clés numériques.

```matlab
m = containers.Map([1 2 3], {'one', 'two', 'three'})
m(2)
remove(m, 1)
m.Count
```


## 🔗 Voir aussi

[dictionary](../dictionary/dictionary.md), [keys](../dictionary/keys.md), [values](../dictionary/values.md), [isKey](../dictionary/isKey.md), [remove](../dictionary/remove.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | classe containers.Map |

<!--
## 👤 Auteur

Allan CORNET
-->
