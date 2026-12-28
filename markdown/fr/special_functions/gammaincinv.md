# gammaincinv

Inverse de la fonction gamma incomplète régularisée.

## 📝 Syntaxe

- X = gammaincinv(Y, A)
- X = gammaincinv(Y, A, type)

## 📥 Argument d'entrée

- Y - probabilités dans [0, 1] : un tableau réel single ou double.
- A - un tableau réel positif ou nul de la taille de <b>Y</b>, ou un scalaire.
- type - <b>'lower'</b> (par défaut) ou <b>'upper'</b>.

## 📤 Argument de sortie

- X - valeurs telles que <b>gammainc(X, A, type) = Y</b>.

## 📄 Description


<b>X = gammaincinv(Y, A)</b> renvoie <b>X</b> tel que <b>gammainc(X, A) = Y</b>. Avec <b>'upper'</b>, <b>X</b> résout <b>gammainc(X, A, 'upper') = Y</b>, ce qui garde toute la précision pour les petites probabilités de queue supérieure. 

<b>Y</b> et <b>A</b> doivent avoir la même taille, ou l'un des deux est un scalaire. <b>gammaincinv(0, A)</b> vaut <b>0</b> et <b>gammaincinv(1, A)</b> vaut <b>Inf</b>. 

Des itérations de Newton sur <b>log(X)</b> partent de la meilleure de trois approximations et restent dans un encadrement réduit par dichotomie.

## 💡 Exemple



```matlab
x = gammaincinv([0.1 0.5 0.9], 2)
gammainc(x, 2)
```


## 🔗 Voir aussi

[gammainc](../special_functions/gammainc.md), [betaincinv](../special_functions/betaincinv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
