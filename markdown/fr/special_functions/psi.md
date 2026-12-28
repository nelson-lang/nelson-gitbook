# psi

Fonctions digamma et polygamma.

## 📝 Syntaxe

- Y = psi(X)
- Y = psi(k, X)

## 📥 Argument d'entrée

- X - un tableau réel positif ou nul, single ou double.
- k - ordre de la dérivée : un scalaire entier positif ou nul.

## 📤 Argument de sortie

- Y - un tableau de la taille et de la classe de <b>X</b>.

## 📄 Description


<b>Y = psi(X)</b> évalue la fonction digamma, dérivée logarithmique de la fonction gamma : <b>psi(x) = gamma'(x) / gamma(x)</b>. <b>psi(0)</b> vaut <b>-Inf</b>. 

<b>Y = psi(k, X)</b> évalue la fonction polygamma d'ordre <b>k</b>, dérivée <b>k</b>-ième de <b>psi</b>. <b>psi(0, X)</b> vaut <b>psi(X)</b>. 

Les valeurs sont calculées avec le développement asymptotique, après décalage des petits arguments avec la récurrence <b>psi(x + 1) = psi(x) + 1/x</b>.

## 💡 Exemple



```matlab
psi(1)
psi(1, [1 2 3])
-psi(1) % Euler constant
```


## 🔗 Voir aussi

[gamma](../special_functions/gamma.md), [gammaln](../special_functions/gammaln.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
