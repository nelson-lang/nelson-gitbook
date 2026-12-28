# bitshift

Décale les bits d'un nombre de positions donné.

## 📝 Syntaxe

- r = bitshift(A, k)
- r = bitshift(A, k, assumedtype)

## 📥 Argument d'entrée

- A - un tableau d'entiers, ou un tableau double de valeurs entières positives ou nulles.
- k - le nombre de positions : positif vers la gauche, négatif vers la droite. Un tableau double ou entier de valeurs entières.
- assumedtype - un nom de classe entière utilisé pour lire un double <b>A</b> (par défaut <b>'uint64'</b>).

## 📤 Argument de sortie

- r - <b>A</b> décalé de <b>k</b> bits, de la même classe que <b>A</b>.

## 📄 Description


<b>r = bitshift(A, k)</b> décale les bits de <b>A</b> de <b>k</b> positions vers la gauche lorsque <b>k</b> est positif, et vers la droite lorsqu'il est négatif. 

Les bits qui dépassent la largeur de la classe entière sont perdus. Un décalage à droite d'un entier signé conserve son signe. 

Lorsque <b>A</b> est un double, le décalage est fait dans <b>assumedtype</b> (<b>uint64</b> par défaut) et le résultat reste double. 

<b>A</b> et <b>k</b> doivent avoir la même taille, ou l'un d'eux doit être un scalaire. Un <b>k</b> single n'est accepté qu'avec un <b>A</b> entier ; les <b>A</b> single et logiques ne sont pas acceptés.

## 💡 Exemple



```matlab
bitshift(uint8(1), 0:8)
bitshift(int8(-100), -1)
bitshift(255, 4, 'uint8')
```


## 🔗 Voir aussi

[bitand](../operators/bitand.md), [bitcmp](../operators/bitcmp.md), [bitget](../operators/bitget.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
