# betaincinv

Inverse de la fonction bêta incomplète régularisée.

## 📝 Syntaxe

- X = betaincinv(Y, Z, W)
- X = betaincinv(Y, Z, W, type)

## 📥 Argument d'entrée

- Y - probabilités dans [0, 1] : un tableau réel single ou double.
- Z - un tableau réel positif ou nul, ou un scalaire.
- W - un tableau réel positif ou nul, ou un scalaire.
- type - <b>'lower'</b> (par défaut) ou <b>'upper'</b>.

## 📤 Argument de sortie

- X - valeurs dans [0, 1] telles que <b>betainc(X, Z, W, type) = Y</b>.

## 📄 Description


<b>X = betaincinv(Y, Z, W)</b> renvoie <b>X</b> tel que <b>betainc(X, Z, W) = Y</b>. Avec <b>'upper'</b>, <b>X</b> résout <b>betainc(X, Z, W, 'upper') = Y</b>. 

Les entrées doivent avoir la même taille, ou être des scalaires. <b>betaincinv(0, Z, W)</b> vaut <b>0</b> et <b>betaincinv(1, Z, W)</b> vaut <b>1</b>. 

Des itérations de Newton sur le logit <b>log(X / (1 - X))</b> partent de la meilleure de trois approximations et restent dans un encadrement réduit par dichotomie.

## 💡 Exemple



```matlab
x = betaincinv([0.1 0.5 0.9], 2, 3)
betainc(x, 2, 3)
```


## 🔗 Voir aussi

[betainc](../special_functions/betainc.md), [gammaincinv](../special_functions/gammaincinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
