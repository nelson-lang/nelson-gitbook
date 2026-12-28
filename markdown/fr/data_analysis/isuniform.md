# isuniform

Teste si un vecteur est régulièrement espacé.

## 📝 Syntaxe

- tf = isuniform(v)
- [tf, step] = isuniform(v)

## 📥 Argument d'entrée

- v - un vecteur numérique réel ou logique.

## 📤 Argument de sortie

- tf - un scalaire logique : <b>true</b> si le pas est constant aux erreurs d'arrondi près.
- step - le pas, ou <b>NaN</b> si <b>v</b> n'est pas régulièrement espacé.

## 📄 Description


<b>[tf, step] = isuniform(v)</b> renvoie <b>true</b> si les éléments consécutifs de <b>v</b> diffèrent tous de la même quantité, avec une tolérance de quatre fois l'espacement en virgule flottante de la plus grande valeur extrême. Un vecteur de moins de deux éléments, ou contenant <b>Inf</b> ou <b>NaN</b>, n'est pas uniforme. 

<b>step</b> garde la classe d'un <b>v</b> en simple précision, et est un double sinon.

## 💡 Exemple



```matlab
[tf, step] = isuniform(0:0.25:1)
isuniform([1 2 4])
```


## 🔗 Voir aussi

[issorted](../data_analysis/issorted.md), [linspace](../elementary_functions/1_array_creation_shape/linspace.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
