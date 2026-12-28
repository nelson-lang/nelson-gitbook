# asserts.containsAny

Vérifie qu'un texte contient au moins un motif attendu.

## 📝 Syntaxe

- asserts.containsAny(text, patterns)
- [res, msg] = asserts.containsAny(text, patterns)

## 📥 Argument d'entrée

- text - Vecteur de caractères ou scalaire string à tester.
- patterns - Vecteur de caractères, scalaire string, tableau de strings ou cellule de vecteurs de caractères. Au moins un motif doit être present.

## 📤 Argument de sortie

- res - true si l'assertion réussit, false sinon.
- msg - message d'échec de l'assertion, vide en cas de succès.

## 📄 Description


L'assertion réussit lorsqu'au moins un motif est trouvé dans text. 

Utiliser asserts.containsAll lorsque chaque motif doit correspondre.

## 💡 Exemples

One pattern present

```matlab
asserts.containsAny('Nelson language', {'toolbox', 'Nelson'});
```
Capture missing patterns

```matlab
[res, msg] = asserts.containsAny('Nelson language', {'toolbox', 'module'});
```


## 🔗 Voir aussi

[asserts.containsAll](../assert_functions/asserts.containsAll.md), [asserts.contains](../assert_functions/asserts.contains.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
