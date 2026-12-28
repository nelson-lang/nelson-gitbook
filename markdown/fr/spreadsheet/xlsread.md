# xlsread

Lire les données d'un fichier tableur Open XML.

## 📝 Syntaxe

- num = xlsread(filename)
- num = xlsread(filename, sheet)
- num = xlsread(filename, sheet, range)
- [num, txt, raw] = xlsread(...)

## 📥 Argument d'entrée

- filename - une chaîne : nom de fichier .xlsx.
- sheet - nom de feuille ou indice de feuille positif.
- range - plage en notation A1, par exemple 'A1' ou 'A1:C4'.

## 📤 Argument de sortie

- num - matrice numérique. Les cellules texte donnent NaN.
- txt - cellule contenant les valeurs texte.
- raw - cellule contenant les valeurs importées.

## 📄 Description


<b>xlsread</b> importe les données de fichiers .xlsx avec le backend Open XML.

## 💡 Exemple

Lire une plage numérique.

```matlab
filename = [tempdir(), 'xlsread_example.xlsx']; xlswrite(filename, [1 2; 3 4], 'Data', 'B2'); [num, txt, raw] = xlsread(filename, 'Data', 'B2:C3')
```


## 🔗 Voir aussi

[xlswrite](../spreadsheet/xlswrite.md), [xlsfinfo](../spreadsheet/xlsfinfo.md), [readmatrix](../spreadsheet/readmatrix.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | support .xlsx Open XML ajouté. |

<!--
## 👤 Auteur

Allan CORNET
-->
