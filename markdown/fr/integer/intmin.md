# intmin

Renvoie le plus petit entier pouvant être représenté pour un type entier.

## 📝 Syntaxe

- imin = intmin()
- imin = intmin(classname)
- imin = intmin('like', p)

## 📥 Argument d'entrée

- classname - une chaîne : par défaut : int32
- p - un tableau d'entiers dont la classe est reprise par le résultat.

## 📤 Argument de sortie

- imin - le plus petit entier

## 📄 Description


<b>imin = intmin(classname)</b> le plus petit entier pouvant être représenté pour un type entier. 

Les valeurs prises en charge pour la chaîne <b>classname</b> sont : 

'int8' 

'uint8' 

'int16' 

'uint16' 

'int32' 

'uint32' 

'int64' 

'uint64' 

<b>intmin('like', p)</b> renvoie la valeur pour la classe entière de <b>p</b>.

## 💡 Exemples



```matlab
A = intmin('int64')
res = class(A)
```


```matlab
A = intmin('uint32')
res = class(C)
```


## 🔗 Voir aussi

[intmax](../integer/intmax.md), [class](../types/class.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | forme 'like' ajoutée. |

<!--
## 👤 Auteur

Allan CORNET
-->
