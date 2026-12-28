# dss

Modèle d'état descripteur.

## 📝 Syntaxe

- sys = dss(A, B, C, D, E)
- sys = dss(A, B, C, D, E, Ts)
- sys = dss(..., name, value)

## 📥 Argument d'entrée

- A, B, C, D - matrices du modèle.
- E - matrice de même taille que A. Elle peut être singulière.
- Ts - période d'échantillonnage.
- name, value - propriétés du modèle.

## 📤 Argument de sortie

- sys - un modèle <b>ss</b>.

## 📄 Description


<b>dss</b> crée le modèle <b>E dx/dt = A x + B u</b>, <b>y = C x + D u</b>. En temps discret, <b>dx/dt</b> est l'état suivant.

## 💡 Exemple



```matlab
sys = dss(-1, 2, 3, 0, 5)
pole(sys)
```


## 🔗 Voir aussi

[ss](../../control_system/1_dynamic_system_models/ss.md), [isproper](../../control_system/1_dynamic_system_models/isproper.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
