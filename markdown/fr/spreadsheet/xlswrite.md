# xlswrite

Écrire des données dans un fichier tableur Open XML.

## 📝 Syntaxe

- status = xlswrite(filename, A)
- status = xlswrite(filename, A, sheet)
- status = xlswrite(filename, A, sheet, range)
- [status, message] = xlswrite(...)

## 📥 Argument d'entrée

- filename - une chaîne : nom de fichier .xlsx.
- A - tableau, cellule, table ou timetable à écrire.
- sheet - nom de feuille ou indice de feuille positif.
- range - cellule de départ ou plage en notation A1.

## 📤 Argument de sortie

- status - valeur logique indiquant si l'écriture a réussi.
- message - chaîne vide en cas de succès, sinon message d'erreur.

## 📄 Description


<b>xlswrite</b> écrit les valeurs Nelson prises en charge dans un fichier .xlsx avec le backend Open XML.

## 💡 Exemple

Écrire puis relire une matrice.

```matlab
filename = [tempdir(), 'xlswrite_example.xlsx']; [status, message] = xlswrite(filename, magic(3), 'Data', 'A1'); values = xlsread(filename, 'Data', 'A1:C3')
```


## 🔗 Voir aussi

[xlsread](../spreadsheet/xlsread.md), [xlsfinfo](../spreadsheet/xlsfinfo.md), [writematrix](../spreadsheet/writematrix.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | support .xlsx Open XML ajouté. |

<!--
## 👤 Auteur

Allan CORNET
-->
