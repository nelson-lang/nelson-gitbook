# unidinv

Inverse de répartition uniforme discrète

## 📝 Syntaxe

- x = unidinv(p, n)

## 📥 Argument d'entrée

- p - probabilités dans l'intervalle [0, 1].
- n - scalaire entier positif ou tableau : valeur maximale.

## 📤 Argument de sortie

- x - valeurs inversés.

## 📄 Description


<b>unidinv</b> calcule l'inverse de répartition de la loi uniforme discrète sur les entiers de 1 a <b>n</b>.

## 💡 Exemple



```matlab
p = [0 0.1 0.5 1];
x = unidinv(p, 5);
```


## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
