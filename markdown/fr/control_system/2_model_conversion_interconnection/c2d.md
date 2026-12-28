# c2d

Convertit le modèle du temps continu au temps discret.

## 📝 Syntaxe

- [P, G] = c2d(A, B, Ts)
- sysd = c2d(sysc, Ts)
- sysd = c2d(sysc, Ts, method)
- sysd = c2d(sysc, Ts, 'prewarp', w0)
- sysd = c2d(sysc, Ts, opts)

## 📥 Argument d'entrée

- A - Matrice d'état : matrice Nx-par-Nx.
- B - Matrice entrée-état : matrice Nx-par-Nu.
- Ts - Temps d'échantillonnage : scalaire positif.
- sysc - Système dynamique en temps continu : modèle LTI.
- method - Méthode de discrétisation : 'zoh', 'foh', 'impulse', 'tustin', 'prewarp', 'matched', 'least-squares'
- w0 - fréquence de pré-distorsion.
- opts - options créées par c2dOptions.

## 📤 Argument de sortie

- P - Matrice de transition d'état (phi)
- G - gamma (matrice de commande discrète)
- sysd - Modèle en temps discret

## 📄 Description


La fonction <b>sysd = c2d(sysc, Ts)</b> discrétise le modèle dynamique en temps continu <b>sysc</b> en utilisant un maintien d'ordre zéro sur les entrées avec un temps d'échantillonnage de <b>Ts</b>. 

Par exemple, vous pouvez utiliser <b>sysd = c2d(sysc, Ts, method)</b> pour spécifier explicitement la méthode de discrétisation. 

<b>'zoh'</b> suppose des entrées constantes entre deux échantillons, et <b>'foh'</b> des entrées linéaires. <b>'impulse'</b> conserve la réponse impulsionnelle aux instants d'échantillonnage. <b>'matched'</b> transforme les pôles et les zéros d'un modèle à une entrée et une sortie. 

<b>'least-squares'</b> cherche un modèle stable dont la réponse en fréquence est proche. Utilisez <b>c2dOptions</b> pour les autres réglages.

## 💡 Exemple



```matlab
A = [1  0.5; 0.5  1 ];
B = [0 -1; 1  0 ];
C = [ -1  0; 0  1 ];
D = [  1  0; 0 -1 ];
sys = ss(A, B, C, D);
Ts = 2;
sysd = c2d(sys, Ts, 'zoh')

```


## 🔗 Voir aussi

[c2dOptions](../../control_system/2_model_conversion_interconnection/c2dOptions.md), [d2c](../../control_system/2_model_conversion_interconnection/d2c.md), [ss](../../control_system/1_dynamic_system_models/ss.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
