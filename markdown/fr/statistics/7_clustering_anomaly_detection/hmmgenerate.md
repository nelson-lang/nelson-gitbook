# hmmgenerate

Génère une séquence de Markov cachée discrète.

## 📝 Syntaxe

- [seq, states] = hmmgenerate(len, trans, emis)

## 📄 Description


<b>hmmgenerate</b> génère des symboles et des états à partir de matrices de transition et d'émission.

## 💡 Exemple



```matlab
trans = [0.7 0.3; 0.4 0.6];
emis = [0.5 0.4 0.1; 0.1 0.3 0.6];
[seq, states] = hmmgenerate(10, trans, emis)
```


## 🔗 Voir aussi

[hmmdecode](../../statistics/7_clustering_anomaly_detection/hmmdecode.md), [hmmviterbi](../../statistics/7_clustering_anomaly_detection/hmmviterbi.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
