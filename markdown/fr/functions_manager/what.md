# what

Obtient la liste des fonctions intégrées et macros de Nelson.

## 📝 Syntaxe

- list\_builtin = what()
- [list\_builtin, list\_macro] = what()
- list\_builtin = what(module\_name)
- [list\_builtin, list\_macro] = what(module\_name)

## 📥 Argument d'entrée

- module\_name - une chaîne de caractères : un nom de module existant. Restreint le résultat aux fonctions intégrées et macros de ce module.

## 📤 Argument de sortie

- list\_builtin - une cellule de chaînes
- list\_macro - une cellule de chaînes

## 📄 Description


<b>what</b> retourne la liste de toutes les fonctions intégrées et macros disponibles dans la session Nelson actuelle. 

Avec un argument <b>module\_name</b>, <b>what</b> ne retourne que les fonctions intégrées et macros appartenant à ce module. Un nom de module inconnu génère une erreur.

## 💡 Exemple



```matlab
l = what()
[l, m] = what()
[l, m] = what('functions_manager')
```


## 🔗 Voir aussi

[which](../functions_manager/which.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
