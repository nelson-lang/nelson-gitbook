# xlsfinfo

Retourner les informations d'un fichier tableur Open XML.

## 📝 Syntaxe

- status = xlsfinfo(filename)
- [status, sheets, format] = xlsfinfo(filename)

## 📥 Argument d'entrée

- filename - une chaîne : nom de fichier .xlsx.

## 📤 Argument de sortie

- status - chaîne de statut du format, ou chaîne vide si le fichier ne peut pas être lu.
- sheets - cellule contenant les noms de feuilles.
- format - chaîne de format.

## 📄 Description


<b>xlsfinfo</b> retourne les métadonnées des fichiers .xlsx pris en charge par le backend Open XML.

## 💡 Exemple

Lister les feuilles d'un classeur.

```matlab
filename = [tempdir(), 'xlsfinfo_example.xlsx']; xlswrite(filename, [1 2], 'Run1', 'A1'); [status, sheets, format] = xlsfinfo(filename)
```


## 🔗 Voir aussi

[xlsread](../spreadsheet/xlsread.md), [xlswrite](../spreadsheet/xlswrite.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
