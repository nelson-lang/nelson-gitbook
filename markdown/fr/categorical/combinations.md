# combinations

Générer toutes les combinaisons de valeurs.

## 📝 Syntaxe

- T = combinations(A1, A2, ...)

## 📥 Argument d'entrée

- A1, A2, ... - Tableaux d'entrée. Chaque entrée est convertie en colonne avant la création des combinaisons.

## 📤 Argument de sortie

- T - Table contenant une ligne pour chaque combinaison des éléments d'entrée.

## 📄 Description


<b>combinations</b> construit une table contenant le produit cartésien des tableaux fournis. 

Quand une variable d'entrée a un nom, ce nom est réutilisé comme nom de variable de table.

## 💡 Exemple

Combiner deux tableaux catégoriels.

```matlab
A = categorical({'small','large'}); B = categorical({'red','blue'}); T = combinations(A, B)
```


## 🔗 Voir aussi

[categorical](../categorical/categorical.md), [table](../table/1_create_convert_tables/table.md), [height](../table/3_summary_information/height.md), [width](../table/3_summary_information/width.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
