# trimdata

Tronque des données à une longueur donnée.

## 📝 Syntaxe

- B = trimdata(A, m)
- B = trimdata(A, m, Name, Value)

## 📥 Argument d'entrée

- A - un tableau : numérique, logique, char, string ou cellule.
- m - longueur cible : un scalaire, ou un vecteur avec une longueur par dimension.
- Side - <b>'trailing'</b> (par défaut), <b>'leading'</b> ou <b>'both'</b>.
- Dimension - <b>'auto'</b> (par défaut) ou les dimensions de calcul.

## 📤 Argument de sortie

- B - le tableau tronqué.

## 📄 Description


<b>B = trimdata(A, m)</b> retire les derniers éléments pour que <b>A</b> ait la longueur <b>m</b> le long de sa première dimension non singleton. Les données déjà plus courtes que <b>m</b> ne changent pas. 

Quand <b>m</b> est un vecteur, <b>m(k)</b> est la longueur le long de la dimension <b>k</b>. 

Avec <b>'Side', 'leading'</b> les premiers éléments sont retirés. Avec <b>'both'</b>, <b>floor(r/2)</b> éléments sont retirés au début et le reste à la fin, <b>r</b> étant le nombre à retirer.

## 💡 Exemple



```matlab
trimdata(1:6, 4)
trimdata(1:6, 3, 'Side', 'both')
trimdata(magic(4), [2 3])
```


## 🔗 Voir aussi

[paddata](../data_analysis/paddata.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
