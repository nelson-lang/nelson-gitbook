# isUnderlyingType

Teste le type de données sous-jacent.

## 📝 Syntaxe

- tf = isUnderlyingType(X, typename)

## 📥 Argument d'entrée

- X - une valeur quelconque.
- typename - un nom de classe, ou une catégorie : <b>'numeric'</b>, <b>'float'</b> ou <b>'integer'</b>.

## 📤 Argument de sortie

- tf - un scalaire logique.

## 📄 Description


<b>tf = isUnderlyingType(X, typename)</b> renvoie <b>true</b> si <b>underlyingType(X)</b> vaut <b>typename</b>, ou appartient à la catégorie donnée. Pour un gpuArray, c'est le type des données sur le périphérique qui est utilisé.

## 💡 Exemple



```matlab
isUnderlyingType(single(1), 'float')
isUnderlyingType(int8(1), 'single')
```


## 🔗 Voir aussi

[underlyingType](../types/underlyingType.md), [isa](../types/isa.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
