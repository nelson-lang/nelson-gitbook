# totaldelay

Retard total entre chaque entrée et chaque sortie.

## 📝 Syntaxe

- td = totaldelay(sys)

## 📥 Argument d'entrée

- sys - un modèle LTI.

## 📤 Argument de sortie

- td - matrice des retards, avec une ligne par sortie et une colonne par entrée.

## 📄 Description


<b>td</b> est la somme des retards d'entrée, de sortie et de voie. Il est dans l'unité de temps du modèle en temps continu, et en nombre d'échantillons en temps discret.

## 💡 Exemple



```matlab
sys = tf(1, [1 1], 'InputDelay', 2, 'OutputDelay', 1.5);
td = totaldelay(sys)
```


## 🔗 Voir aussi

[hasdelay](../../control_system/1_dynamic_system_models/hasdelay.md), [absorbDelay](../../control_system/2_model_conversion_interconnection/absorbDelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
