# gpurng

Contrôle les nombres aléatoires tirés sur le GPU.

## 📝 Syntaxe

- gpurng(seed)
- gpurng('default')
- gpurng('shuffle')
- gpurng(settings)
- settings = gpurng
- previous = gpurng(seed)

## 📥 Argument d'entrée

- seed - un entier positif ou nul inférieur à 2^32.
- settings - une structure rendue par gpurng : ses champs Seed et State restaurent le flux.

## 📤 Argument de sortie

- settings - une structure avec les champs Type ('CounterHash'), Seed et State.

## 📄 Description


<b>rand</b> et <b>randn</b> appelés avec <b>'gpuArray'</b> tirent leurs nombres d'un générateur à compteur : la valeur d'un élément ne dépend que de la graine, du numéro d'appel et de la position de l'élément, jamais de la taille du tableau ni du partage du travail entre les fils. 

<b>gpurng(seed)</b> démarre le flux d'une graine ; la même graine donne les mêmes nombres. <b>gpurng('default')</b> équivaut à <b>gpurng(0)</b>, le flux dont le module part. <b>gpurng('shuffle')</b> prend la graine dans l'horloge. <b>settings = gpurng</b> sauvegarde le flux et <b>gpurng(settings)</b> le restaure. 

Le flux n'est pas celui du <b>rand</b> de l'hôte : les nombres diffèrent de ceux de l'hôte pour une même graine.

## 💡 Exemple



```matlab
if canUseGPU()
  gpurng(7);
  a = gather(rand(3, 1, 'gpuArray'));
  gpurng(7);
  b = gather(rand(3, 1, 'gpuArray'));
  isequal(a, b)
end
```


## 🔗 Voir aussi

[gpuArray](../gpu_engine/gpuArray.md), [gpuDevice](../gpu_engine/gpuDevice.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
