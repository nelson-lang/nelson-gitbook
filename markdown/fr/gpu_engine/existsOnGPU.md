# existsOnGPU

Vérifie qu'une valeur est un gpuArray présent sur le périphérique.

## 📝 Syntaxe

- tf = existsOnGPU(x)

## 📥 Argument d'entrée

- x - une valeur quelconque.

## 📤 Argument de sortie

- tf - vrai quand x est un gpuArray dont les données sont encore sur le périphérique.

## 📄 Description


<b>existsOnGPU(x)</b> renvoie <b>true</b> pour un <b>gpuArray</b> valide et <b>false</b> pour toute autre valeur, y compris un gpuArray dont le handle n'est plus valide.

## 💡 Exemple



```matlab
if canUseGPU()
  g = gpuArray(single(1:3));
  existsOnGPU(g)
  existsOnGPU(1:3)
end
```


## 🔗 Voir aussi

[isgpuarray](../gpu_engine/isgpuarray.md), [gpuArray](../gpu_engine/gpuArray.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
