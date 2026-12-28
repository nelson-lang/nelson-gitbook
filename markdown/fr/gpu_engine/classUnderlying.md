# classUnderlying

Classe des données d'un gpuArray.

## 📝 Syntaxe

- c = classUnderlying(G)

## 📥 Argument d'entrée

- G - un gpuArray.

## 📤 Argument de sortie

- c - un vecteur de caractères.

## 📄 Description


<b>c = classUnderlying(G)</b> renvoie la classe des valeurs stockées sur le périphérique, comme <b>underlyingType(G)</b>.

## 💡 Exemple



```matlab
classUnderlying(gpuArray(single(1)))
```


## 🔗 Voir aussi

[isaUnderlying](../gpu_engine/isaUnderlying.md), [underlyingType](../types/underlyingType.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
