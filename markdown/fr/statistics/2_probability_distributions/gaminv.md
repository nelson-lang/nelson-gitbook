# gaminv

Fonction de répartition inverse gamma

## 📝 Syntaxe

- x = gaminv(p, a)
- x = gaminv(p, a, b)

## 📥 Argument d'entrée

- p - tableau numérique réel de probabilités.
- a - paramètre de forme positif.
- b - paramètre d'échelle positif, 1 par défaut.

## 📤 Argument de sortie

- x - valeurs inversés de queue inférieure gamma.

## 📄 Description


<b>gaminv</b> calcule les probabilités inversés de queue inférieure gamma.

## 💡 Exemple



```matlab
p = [0.025 0.5 0.975];
x = gaminv(p, 2, 3);
```


## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
