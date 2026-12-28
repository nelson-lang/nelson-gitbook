# bitset

Positionne un bit à une position donnée.

## 📝 Syntaxe

- r = bitset(A, pos)
- r = bitset(A, pos, val)
- r = bitset(A, pos, assumedtype)
- r = bitset(A, pos, val, assumedtype)

## 📥 Argument d'entrée

- A - un tableau d'entiers, ou un tableau double de valeurs entières positives ou nulles.
- pos - la position du bit (1 est le bit de poids faible).
- val - la valeur du bit, <b>0</b> ou <b>1</b> (par défaut <b>1</b>).
- assumedtype - un nom de classe entière utilisé pour lire un double <b>A</b> (par défaut <b>'uint64'</b>).

## 📤 Argument de sortie

- r - <b>A</b> avec le bit en position <b>pos</b> fixé à <b>val</b>.

## 📄 Description


<b>r = bitset(A, pos)</b> met à <b>1</b> le bit en position <b>pos</b> de <b>A</b>. 

<b>r = bitset(A, pos, val)</b> met ce bit à <b>val</b>. 

Toutes les entrées non scalaires doivent avoir la même taille. Un <b>val</b> non nul met le bit à 1, zéro le met à 0. 

Lorsque <b>A</b> est un double, le résultat est double ; les entrées single ne sont pas acceptées.

## 💡 Exemple



```matlab
bitset(uint8(0), 3)
```


## 🔗 Voir aussi

[bitget](../operators/bitget.md), [bitand](../operators/bitand.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
