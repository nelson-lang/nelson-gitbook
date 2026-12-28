# rss

Modèle d'état stable aléatoire à temps continu.

## 📝 Syntaxe

- sys = rss(n)
- sys = rss(n, p, m)
- sys = rss(n, p, m, s1, s2, ...)

## 📥 Argument d'entrée

- n - nombre d'états, aléatoire par défaut.
- p - nombre de sorties, 1 par défaut.
- m - nombre d'entrées, 1 par défaut.
- s1, s2 - tailles d'un tableau de modèles.

## 📤 Argument de sortie

- sys - modèle ss, ou tableau de modèles ss.

## 📄 Description


<b>rss</b> crée un modèle stable avec des valeurs aléatoires. Certains éléments de <b>B</b>, <b>C</b> et <b>D</b> sont nuls. 

Utilisez <b>rng</b> pour obtenir de nouveau le même modèle.

## 💡 Exemple



```matlab
sys = rss(3, 2, 1)
isstable(sys)
```


## 🔗 Voir aussi

[drss](../../control_system/1_dynamic_system_models/drss.md), [ss](../../control_system/1_dynamic_system_models/ss.md), [isstable](../../signal_processing/4_digital_filters/isstable.md), [stack](../../control_system/1_dynamic_system_models/stack.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
