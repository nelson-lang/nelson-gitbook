# hmmdecode

Probabilités posterieures des états d'un modèle de Markov cache discret.

## 📝 Syntaxe

- pstates = hmmdecode(seq, trans, emis)
- [pstates, logpseq] = hmmdecode(seq, trans, emis)

## 📄 Description


<b>hmmdecode</b> utilise un passage forward-backward mis à l'échelle pour calculer les probabilités posterieures des états et la log-vraisemblance de la séquence.

## 💡 Exemple



```matlab
seq = [1 2 3 2 1];
trans = [0.7 0.3; 0.4 0.6];
emis = [0.5 0.4 0.1; 0.1 0.3 0.6];
[pstates, logpseq] = hmmdecode(seq, trans, emis)
```


## 🔗 Voir aussi

[hmmviterbi](../../statistics/7_clustering_anomaly_detection/hmmviterbi.md), [hmmtrain](../../statistics/7_clustering_anomaly_detection/hmmtrain.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
