# trapz

Intégration numérique par la méthode des trapezes.

## 📝 Syntaxe

- Z = trapz(Y)
- Z = trapz(X, Y)
- Z = trapz(Y, dim)
- Z = trapz(X, Y, dim)

## 📥 Argument d'entrée

- Y - vecteur ou matrice (réel ou single)
- X - espacement des points : vecteur
- dim - dimension : entier positif scalaire

## 📤 Argument de sortie

- Z - intégrale : scalaire, vecteur ou matrice.

## 📄 Description


<b>trapz(Y)</b> calcule l'intégrale approchée de <b>Y</b> par la méthode des trapezes avec un espacement unitaire, selon la première dimension non singulière. 

<b>trapz(X, Y)</b> intègre <b>Y</b> par rapport aux coordonnées données par <b>X</b>. 

Utilisez <b>dim</b> pour intégrer selon une dimension donnée.

## 💡 Exemple



```matlab
x = 0:0.1:pi;
Z = trapz(x, sin(x))
```


## 🔗 Voir aussi

[cumtrapz](../1_linear_systems/cumtrapz.md), [sum](../../data_analysis/sum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
