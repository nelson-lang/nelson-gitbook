# summary

Resumer les variables de table ou les valeurs catégorielles.

## 📝 Syntaxe

- S = summary(T)
- summary(A)

## 📥 Argument d'entrée

- T - Table d'entrée.
- A - Tableau catégoriel d'entrée.

## 📤 Argument de sortie

- S - Structure contenant les informations de résume des variables de table.

## 📄 Description


<b>summary</b> retourne la taille et le type de chaque variable de table. 

Les variables numériques de table incluent aussi le minimum, le maximum, la moyenne, la médiane, l'écart type et le nombre de valeurs manquantes. 

Pour les tableaux catégoriels, <b>summary</b> affiche le nombre d'éléments pour chaque catégorie et pour les valeurs non définies.

## 💡 Exemples

Resumer une table.

```matlab
T = table([1; 2; 3], ["a"; "b"; "c"], 'VariableNames', {'A', 'Label'});
S = summary(T)
```
Afficher les comptes catégoriels.

```matlab
A = categorical({'red','blue','red',''});
summary(A)
```


## 🔗 Voir aussi

[table](../table/1_create_convert_tables/table.md), [categorical](../categorical/categorical.md), [countcats](../categorical/countcats.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
