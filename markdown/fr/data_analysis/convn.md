# convn

Convolution N-D.

## 📝 Syntaxe

- C = convn(A, B)
- C = convn(A, B, shape)

## 📥 Argument d'entrée

- A - un tableau N-D numérique, char ou logique.
- B - un tableau N-D numérique, char ou logique.
- shape - <b>'full'</b> (par défaut), <b>'same'</b> ou <b>'valid'</b>.

## 📤 Argument de sortie

- C - la convolution : double, ou single si une entrée est single.

## 📄 Description


<b>C = convn(A, B)</b> renvoie la convolution N-D de <b>A</b> et <b>B</b>, de taille <b>size(A) + size(B) - 1</b>. 

<b>'same'</b> garde la partie centrale de la taille de <b>A</b>. <b>'valid'</b> garde seulement les valeurs calculées sans remplissage par des zéros, de taille <b>max(size(A) - size(B) + 1, 0)</b>. 

Les entrées entières, char et logiques sont calculées en double. Deux entrées d'au plus deux dimensions utilisent <b>conv2</b>.

## 💡 Exemple



```matlab
A = reshape(1:8, 2, 2, 2);
C = convn(A, ones(2, 2, 2))
S = convn(A, ones(2, 1, 2), 'same')
```


## 🔗 Voir aussi

[conv2](../data_analysis/conv2.md), [conv](../data_analysis/conv.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
