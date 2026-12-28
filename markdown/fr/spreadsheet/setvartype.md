# setvartype

Définir les types de données des variables sélectionnées.

## 📝 Syntaxe

- opts = setvartype(opts, selection, types)

## 📥 Argument d'entrée

- opts - un objet d'options d'importation (texte délimite ou feuille de calcul).
- selection - noms de variables (chaîne de caractères, tableau de chaînes ou cellule) ou indices numériques.
- types - un type unique applique à toutes les variables sélectionnées, ou un type par variable sélectionnée.

## 📤 Argument de sortie

- opts - l'objet d'options d'importation mis à jour.

## 📄 Description


<b>setvartype</b> définit les types de données des variables sélectionnées d'un objet d'options d'importation, en mettant à jour <b>VariableTypes</b> et les options par variable.

## 💡 Exemple



```matlab
opts = delimitedTextImportOptions('NumVariables', 2);
opts.VariableNames = ["id", "value"];
opts = setvartype(opts, ["id", "value"], 'double')
```


## 🔗 Voir aussi

[setvaropts](../spreadsheet/setvaropts.md), [getvaropts](../spreadsheet/getvaropts.md), [delimitedTextImportOptions](../spreadsheet/delimitedTextImportOptions.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
