# paddata

Complète des données jusqu'à une longueur donnée.

## 📝 Syntaxe

- B = paddata(A, m)
- B = paddata(A, m, Name, Value)

## 📥 Argument d'entrée

- A - un tableau : numérique, logique, char, string ou cellule.
- m - longueur cible : un scalaire, ou un vecteur avec une longueur par dimension.
- Pattern - <b>'constant'</b> (par défaut), <b>'edge'</b>, <b>'circular'</b>, <b>'flip'</b> ou <b>'reflect'</b>.
- FillValue - valeur utilisée par le motif <b>'constant'</b>. Par défaut : 0, <b>false</b>, <b>char(0)</b>, une chaîne manquante ou une cellule vide.
- Side - <b>'trailing'</b> (par défaut), <b>'leading'</b> ou <b>'both'</b>.
- Dimension - <b>'auto'</b> (par défaut) ou les dimensions de calcul.

## 📤 Argument de sortie

- B - le tableau complété.

## 📄 Description


<b>B = paddata(A, m)</b> ajoute des valeurs pour que <b>A</b> ait la longueur <b>m</b> le long de sa première dimension non singleton. Les données déjà plus longues que <b>m</b> ne changent pas. 

<b>'edge'</b> répète les valeurs extrêmes, <b>'circular'</b> répète les données périodiquement, <b>'flip'</b> les reflète en incluant les valeurs extrêmes et <b>'reflect'</b> les reflète sans les répéter. 

Avec <b>'Side', 'both'</b>, <b>floor(r/2)</b> valeurs sont ajoutées au début et le reste à la fin, <b>r</b> étant le nombre à ajouter.

## 💡 Exemple



```matlab
paddata(1:3, 5)
paddata(1:3, 8, 'Pattern', 'reflect')
paddata([1 2; 3 4], [3 4], 'FillValue', NaN)
```


## 🔗 Voir aussi

[trimdata](../data_analysis/trimdata.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
