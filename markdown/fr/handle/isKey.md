# isKey

Déterminer si un objet contient une clé.

## 📝 Syntaxe

- tf = isKey(obj, key)

## 📥 Argument d'entrée

- obj - objet qui implémente la recherche par clé.
- key - clé à rechercher.

## 📤 Argument de sortie

- tf - valeur logique : true lorsque la clé existe.

## 📄 Description


isKey delegue la recherche de clé au type de l'objet passe en premier argument. 

Si le premier argument n'implémente pas la recherche par clé, Nelson signale que la fonction n'est pas implémentée pour ce type.

## Fonction(s) utilisée(s)


    dictionary
  

## 💡 Exemple

Tester si un dictionnaire contient une clé.

```matlab
d = dictionary(["one" "two"], [1 2]);
tf = isKey(d, "two")
```


## 🔗 Voir aussi

[dictionary](../dictionary/dictionary.md), [lookup](../handle/lookup.md), [insert](../handle/insert.md), [remove](../handle/remove.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
