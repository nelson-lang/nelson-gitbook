# clip

Limiter des valeurs a un intervalle.

## 📝 Syntaxe

- Y = clip(X, lowerBound, upperBound)

## 📥 Argument d'entrée

- X - un tableau numérique ou logique.
- lowerBound - un scalaire numérique : borne inférieure de l'intervalle.
- upperBound - un scalaire numérique : borne supérieure de l'intervalle.

## 📤 Argument de sortie

- Y - le tableau limite, de même taille que X.

## 📄 Description


<b>clip</b> limite les valeurs de <b>X</b> a l'intervalle <b>[lowerBound, upperBound]</b>. 

Les valeurs inférieures à <b>lowerBound</b> sont fixées a <b>lowerBound</b> et les valeurs supérieures à <b>upperBound</b> sont fixées a <b>upperBound</b>. 

Les valeurs <b>NaN</b> d'une entrée en virgule flottante sont préservées.

## 💡 Exemple



```matlab
Y = clip([-2 0 5 10], 0, 8)
```


## 🔗 Voir aussi

[min](../../data_analysis/min.md), [max](../../data_analysis/max.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.13.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
