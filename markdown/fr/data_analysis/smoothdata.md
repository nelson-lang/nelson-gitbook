# smoothdata

Lisse des données bruitées.

## 📝 Syntaxe

- B = smoothdata(A)
- B = smoothdata(A, method)
- B = smoothdata(A, method, window)
- B = smoothdata(A, dim)
- B = smoothdata(A, dim, method)
- B = smoothdata(A, dim, method, window)
- B = smoothdata(\_\_, nanflag)
- B = smoothdata(\_\_, Name, Value)
- [B, window] = smoothdata(\_\_)

## 📥 Argument d'entrée

- A - vecteur ou matrice d'entrée : numérique ou logique.
- method - un vecteur de caractères ou une chaîne : méthode de lissage. Voir la description pour la liste des méthodes supportées.
- window - un scalaire positif ou un vecteur à deux éléments <b>[arriere avant]</b> : longueur de la fenêtre glissante.
- dim - dimension le long de laquelle opérer : entier positif scalaire.
- nanflag - un vecteur de caractères ou une chaîne : <b>'omitnan'</b> (par défaut) ou <b>'includenan'</b>.
- Name, Value - paires nom/valeur : <b>'SamplePoints'</b>, <b>'SmoothingFactor'</b>, <b>'Degree'</b>.

## 📤 Argument de sortie

- B - données lissées.
- window - longueur de la fenêtre glissante utilisée pour le lissage.

## 📄 Description


<b>smoothdata</b> lisse des données bruitées dans un vecteur ou dans les colonnes d'une matrice. 

Par défaut, <b>smoothdata</b> opère le long de la première dimension non singleton avec la méthode <b>'movmean'</b> et une longueur de fenêtre heuristique choisie à partir des données. 

Les valeurs supportées de <b>method</b> sont : 

<b>'movmean'</b> : moyenne glissante sur chaque fenêtre (par défaut). 

<b>'movmedian'</b> : médiane glissante sur chaque fenêtre. 

<b>'gaussian'</b> : moyenne pondérée glissante avec des poids gaussiens. 

<b>'lowess'</b> : régression locale avec un polynôme de degré un. 

<b>'loess'</b> : régression locale avec un polynôme de degré deux. 

<b>'sgolay'</b> : filtre polynomial de Savitzky-Golay (utiliser <b>'Degree'</b> pour fixer le degré du polynôme, 2 par défaut). 

Le drapeau <b>'omitnan'</b> (par défaut) ignore les valeurs <b>NaN</b> dans chaque fenêtre, tandis que <b>'includenan'</b> les propage. 

<b>'SmoothingFactor'</b> est un scalaire entre 0 et 1 qui règle la longueur de fenêtre choisie automatiquement ; des valeurs plus grandes lissent davantage. 

<b>'SamplePoints'</b> est un vecteur de coordonnées d'échantillonnage uniformément espacées ; la fenêtre est alors exprimée dans les unités de ces coordonnées. 

Les méthodes robustes <b>'rlowess'</b> et <b>'rloess'</b> ne sont pas encore supportées.

## 💡 Exemples

moyenne glissante

```matlab
A = [1 2 10 4 5];
B = smoothdata(A, 'movmean', 3)
```
lissage gaussien

```matlab
A = [1 2 10 4 5];
B = smoothdata(A, 'gaussian', 3)
```
fenêtre choisie automatiquement

```matlab
A = [1 2 10 4 5];
[B, window] = smoothdata(A)
```


## 🔗 Voir aussi

[movmean](../data_analysis/movmean.md), [movmedian](../data_analysis/movmedian.md), [fillmissing](../data_analysis/fillmissing.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
