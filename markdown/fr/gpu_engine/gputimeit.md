# gputimeit

Chronomètre une fonction exécutée sur le GPU.

## 📝 Syntaxe

- t = gputimeit(f)
- t = gputimeit(f, n)

## 📥 Argument d'entrée

- f - un handle de fonction sans argument d'entrée.
- n - nombre de sorties demandées à f (par défaut : 1, ou 0 quand f ne renvoie rien).

## 📤 Argument de sortie

- t - le temps typique, en secondes, d'une exécution de f menée à son terme.

## 📄 Description


<b>gputimeit(f)</b> appelle f plusieurs fois, attend la fin du périphérique après chaque série d'appels et renvoie le temps médian d'un appel. Le premier appel, qui compile les noyaux GPU, n'est pas chronométré. 

Contrairement à <b>tic</b> et <b>toc</b> seuls, le résultat inclut le temps d'exécution du périphérique, pas seulement celui de la mise en file du calcul.

## 💡 Exemple



```matlab
if canUseGPU()
  a = gpuArray(rand(1000, 'single'));
  t = gputimeit(@() a * a)
end
```


## 🔗 Voir aussi

[gpuDevice](../gpu_engine/gpuDevice.md), [timeit](../time/7_timers/timeit.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
