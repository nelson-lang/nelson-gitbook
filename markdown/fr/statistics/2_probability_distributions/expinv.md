# expinv

Fonction de répartition inverse exponentielle

## 📝 Syntaxe

- x = expinv(p)
- x = expinv(p, mu)

## 📥 Argument d'entrée

- p - tableau numérique réel de probabilités.
- mu - moyenne positive, 1 par défaut.

## 📤 Argument de sortie

- x - valeurs inversés de queue inférieure exponentielle.

## 📄 Description


<b>expinv</b> calcule les probabilités inversés de queue inférieure exponentielle.

## 💡 Exemple



```matlab
p = [0.025 0.5 0.975];
x = expinv(p, 3);
```


## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
