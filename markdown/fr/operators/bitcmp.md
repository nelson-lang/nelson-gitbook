# bitcmp

Complément bit à bit.

## 📝 Syntaxe

- r = bitcmp(A)
- r = bitcmp(A, assumedtype)

## 📥 Argument d'entrée

- A - un tableau d'entiers, ou un double de valeurs entières positives.
- assumedtype - un nom de classe entière pour interpréter un <b>A</b> double.

## 📤 Argument de sortie

- r - le complément bit à bit de <b>A</b>.

## 📄 Description


<b>r = bitcmp(A)</b> renvoie le complément bit à bit de <b>A</b>, la largeur étant donnée par la classe entière de <b>A</b>. 

Lorsque <b>A</b> est un double, ses valeurs sont lues comme <b>uint64</b> sauf si <b>assumedtype</b> (par exemple <b>'uint8'</b>) fixe une autre classe entière ; le résultat reste double. 

Les entrées single et logiques ne sont pas acceptées.

## 💡 Exemple



```matlab
bitcmp(uint8(5))
```


## 🔗 Voir aussi

[bitand](../operators/bitand.md), [bitor](../operators/bitor.md), [bitxor](../operators/bitxor.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
