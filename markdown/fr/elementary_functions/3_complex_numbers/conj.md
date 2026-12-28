# conj

Conjugué complexe

## 📝 Syntaxe

- CZ = conj(M)

## 📥 Argument d'entrée

- M - une variable

## 📤 Argument de sortie

- CZ - résultat de conj : conjugué complexe.

## 📄 Description


<b>conj</b> renvoie le conjugué complexe. 

Pour un modèle <b>tf</b>, <b>ss</b> ou <b>zpk</b>, <b>conj</b> renvoie le modèle dont les coefficients sont conjugués.

## 💡 Exemple



```matlab
x = [1+i,-i;i,2i];
r = conj(x)
```


## 🔗 Voir aussi

[real](../../elementary_functions/3_complex_numbers/real.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
