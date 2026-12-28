# tfdata

Accède aux données d'un modèle en fonction de transfert.

## 📝 Syntaxe

- [numerator, denominator] = tfdata(sys)
- [numerator, denominator, Ts] = tfdata(sys)
- [numerator, denominator] = tfdata(sys, 'v')
- sys = tf(numerator, denominator)
- sys = tf(numerator, denominator, Ts)

## 📥 Argument d'entrée

- sys - un modèle LTI.

## 📤 Argument de sortie

- numerator - tableau de cellules de vecteurs ligne, un par voie, ou un vecteur ligne avec <b>'v'</b> et une entrée et une sortie.
- denominator - tableau de cellules de vecteurs ligne, un par voie, ou un vecteur ligne avec <b>'v'</b> et une entrée et une sortie.
- Ts - Temps d'échantillonnage Ts, par défaut : en secondes

## 📄 Description


La fonction <b>tfdata(sys)</b> récupère les coefficients du numérateur et du dénominateur ainsi que le temps d'échantillonnage (si présent) du modèle de fonction de transfert. 

Les coefficients sont des tableaux de cellules, avec une ligne par sortie et une colonne par entrée. <b>tfdata(sys, 'v')</b> renvoie des vecteurs ligne pour un modèle à une entrée et une sortie.

## 💡 Exemple



```matlab
numerator = 10;
denominator = [20, 33, 44];
sys = tf(numerator, denominator)
[num, den] = tfdata(sys)
[num, den] = tfdata(sys, 'v')
```


## 🔗 Voir aussi

[tf](../../control_system/1_dynamic_system_models/tf.md), [zpkdata](../../control_system/1_dynamic_system_models/zpkdata.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
