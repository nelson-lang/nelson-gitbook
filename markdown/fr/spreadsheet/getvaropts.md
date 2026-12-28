# getvaropts

Obtenir les options d'importation des variables sélectionnées.

## 📝 Syntaxe

- value = getvaropts(opts, selection)

## 📥 Argument d'entrée

- opts - un objet d'options d'importation (texte délimite ou feuille de calcul).
- selection - noms de variables (chaîne de caractères, tableau de chaînes ou cellule) ou indices numériques.

## 📤 Argument de sortie

- value - un tableau de structures contenant les options par variable des variables sélectionnées.

## 📄 Description


<b>getvaropts</b> retourne les options d'importation par variable des variables sélectionnées d'un objet d'options d'importation.

## 💡 Exemple



```matlab
opts = delimitedTextImportOptions('NumVariables', 2);
opts.VariableNames = ["date", "value"];
opts.VariableTypes = ["datetime", "double"];
opts = setvaropts(opts, "date", 'InputFormat', 'MM/dd/yy');
getvaropts(opts, "date")
```


## 🔗 Voir aussi

[setvaropts](../spreadsheet/setvaropts.md), [setvartype](../spreadsheet/setvartype.md), [delimitedTextImportOptions](../spreadsheet/delimitedTextImportOptions.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
