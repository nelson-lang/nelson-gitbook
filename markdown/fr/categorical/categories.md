# categories

Lister les catégories d'un tableau catégoriel.

## 📝 Syntaxe

- names = categories(A)
- names = categories(A, 'OutputType', type)

## 📥 Argument d'entrée

- A - Tableau catégoriel d'entrée.
- type - Représentation de sortie: <b>'char'</b>, <b>'string'</b> ou <b>'categorical'</b>.

## 📤 Argument de sortie

- names - Noms de catégories dans l'ordre des catégories.

## 📄 Description


<b>categories</b> retourne la liste des catégories associée à un tableau catégoriel. 

Les éléments non définis ne sont pas des catégories. La sortie par défaut est un tableau de cellules de chaînes de caractères.

## 💡 Exemples

Retourner les noms de catégories.

```matlab
A = categorical({'red','blue','red'}); names = categories(A)
```
Retourner les noms sous forme de strings.

```matlab
A = categorical({'small','large'}); names = categories(A, 'OutputType', 'string')
```


## 🔗 Voir aussi

[categorical](../categorical/categorical.md), [addcats](../categorical/addcats.md), [renamecats](../categorical/renamecats.md), [reordercats](../categorical/reordercats.md), [iscategory](../categorical/iscategory.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
