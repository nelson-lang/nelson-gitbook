# are

Solution d'équation algébrique de Riccati.

## 📝 Syntaxe

- X = are(A, B, C)

## 📥 Argument d'entrée

- A - matrice d'état carrée.
- B - matrice symétrique non négative du terme quadratique.
- C - matrice symétrique de pondération d'état.

## 📤 Argument de sortie

- X - solution stabilisante.

## 📄 Description


<b>are</b> résout <b>A' \* X + X \* A - X \* B \* X + C = 0</b>.

## 💡 Exemple



```matlab

A = [-1 0; 0 -2];
B = [1 0; 0 0];
C = eye(2);
X = are(A, B, C)

```


## 🔗 Voir aussi

[care](../../control_system/5_control_design_tuning/care.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
