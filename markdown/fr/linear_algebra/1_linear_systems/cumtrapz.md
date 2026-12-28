# cumtrapz

Intégration numérique cumulative par la méthode des trapezes.

## 📝 Syntaxe

- Z = cumtrapz(Y)
- Z = cumtrapz(X, Y)
- Z = cumtrapz(Y, dim)
- Z = cumtrapz(X, Y, dim)

## 📥 Argument d'entrée

- Y - vecteur ou matrice (réel ou single)
- X - espacement des points : vecteur
- dim - dimension : entier positif scalaire

## 📤 Argument de sortie

- Z - intégrale cumulative : même taille que Y.

## 📄 Description


<b>cumtrapz(Y)</b> calcule l'intégrale cumulative de <b>Y</b> par la méthode des trapezes avec un espacement unitaire, selon la première dimension non singulière. 

<b>cumtrapz(X, Y)</b> intègre <b>Y</b> par rapport aux coordonnées données par <b>X</b>. 

Le résultat a la même taille que <b>Y</b>, et sa première valeur selon la dimension de travail vaut <b>0</b>.

## 💡 Exemple



```matlab
x = 0:0.1:pi;
Z = cumtrapz(x, sin(x))
```


## 🔗 Voir aussi

[trapz](../1_linear_systems/trapz.md), [cumsum](../../data_analysis/cumsum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
