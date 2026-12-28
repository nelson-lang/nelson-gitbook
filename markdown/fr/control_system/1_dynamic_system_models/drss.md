# drss

Modèle d'état stable aléatoire à temps discret.

## 📝 Syntaxe

- sys = drss(n)
- sys = drss(n, p, m)
- sys = drss(n, p, m, s1, s2, ...)

## 📥 Argument d'entrée

- n - nombre d'états, aléatoire par défaut.
- p - nombre de sorties, 1 par défaut.
- m - nombre d'entrées, 1 par défaut.
- s1, s2 - tailles d'un tableau de modèles.

## 📤 Argument de sortie

- sys - modèle ss, ou tableau de modèles ss.

## 📄 Description


<b>drss</b> crée un modèle stable avec des valeurs aléatoires. Certains éléments de <b>B</b>, <b>C</b> et <b>D</b> sont nuls. La période d'échantillonnage n'est pas précisée (-1). 

Utilisez <b>rng</b> pour obtenir de nouveau le même modèle.

## 💡 Exemple



```matlab
sys = drss(3, 2, 1)
isstable(sys)
```


## 🔗 Voir aussi

[rss](../../control_system/1_dynamic_system_models/rss.md), [ss](../../control_system/1_dynamic_system_models/ss.md), [isstable](../../signal_processing/4_digital_filters/isstable.md), [stack](../../control_system/1_dynamic_system_models/stack.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
