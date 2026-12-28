# legendre

Fonctions de Legendre associées.

## 📝 Syntaxe

- P = legendre(n, X)
- P = legendre(n, X, normalization)

## 📥 Argument d'entrée

- n - degré : un scalaire entier positif ou nul.
- X - un tableau réel single ou double avec des valeurs dans [-1, 1].
- normalization - <b>'unnorm'</b> (par défaut), <b>'sch'</b> (semi-normalisée de Schmidt) ou <b>'norm'</b> (complètement normalisée).

## 📤 Argument de sortie

- P - valeurs des ordres <b>m = 0..n</b> le long de la première dimension.

## 📄 Description


<b>P = legendre(n, X)</b> évalue les fonctions de Legendre associées <b>P(n, m, x)</b> de degré <b>n</b> et d'ordres <b>m = 0, 1, ..., n</b>, avec le facteur <b>(-1)^m</b>. La ligne <b>m + 1</b> de <b>P</b> contient l'ordre <b>m</b>. 

Pour un vecteur <b>X</b>, <b>P</b> est de taille <b>(n + 1)</b> x <b>numel(X)</b>. Pour un tableau, <b>P</b> est de taille <b>[n + 1, size(X)]</b>. 

<b>'sch'</b> multiplié par <b>(-1)^m \* sqrt(2 \* (n - m)! / (n + m)!)</b> pour <b>m > 0</b>, et <b>'norm'</b> par <b>(-1)^m \* sqrt((n + 1/2) \* (n - m)! / (n + m)!)</b>. 

Les valeurs sont calculées avec une récurrence normalisée qui ne déborde pas pour les grands <b>n</b>.

## 💡 Exemple



```matlab
legendre(2, [0 0.5 1])
legendre(3, 0.1, 'sch')
```


## 🔗 Voir aussi

[polyval](../polynomial_functions/polyval.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
