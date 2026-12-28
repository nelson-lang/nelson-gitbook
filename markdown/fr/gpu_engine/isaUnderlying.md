# isaUnderlying

Teste la classe des données d'un gpuArray.

## 📝 Syntaxe

- tf = isaUnderlying(G, typename)

## 📥 Argument d'entrée

- G - un gpuArray.
- typename - un nom de classe, ou <b>'numeric'</b>, <b>'float'</b> ou <b>'integer'</b>.

## 📤 Argument de sortie

- tf - un scalaire logique.

## 📄 Description


<b>tf = isaUnderlying(G, typename)</b> renvoie <b>true</b> si les valeurs stockées sur le périphérique sont de classe <b>typename</b> ou de la catégorie donnée, comme <b>isUnderlyingType(G, typename)</b>.

## 💡 Exemple



```matlab
isaUnderlying(gpuArray(single(1)), 'float')
```


## 🔗 Voir aussi

[classUnderlying](../gpu_engine/classUnderlying.md), [isUnderlyingType](../types/isUnderlyingType.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
