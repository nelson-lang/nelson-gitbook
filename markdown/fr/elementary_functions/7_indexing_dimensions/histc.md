# histc

Comptage d'histogramme avec bornes explicites.

## 📝 Syntaxe

- N = histc(X, edges)
- [N, bin] = histc(X, edges)
- N = histc(X, edges, dim)

## 📥 Argument d'entrée

- X - Tableau numérique ou logique.
- edges - Vecteur numérique de bornes.
- dim - Dimension de travail.

## 📤 Argument de sortie

- N - Comptages pour chaque intervalle.
- bin - Indice de classe pour chaque élément de X.

## 📄 Description


<b>histc</b> compte les valeurs dans les classes définies par <b>edges</b>. Les valeurs égales à la dernière borne sont comptées dans la dernière classe.

## 💡 Exemple



```matlab
[N, bin] = histc([0 1 1.5 2], [0 1 2])
```


## 🔗 Voir aussi

[histcounts](../../elementary_functions/7_indexing_dimensions/histcounts.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
