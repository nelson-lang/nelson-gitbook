# gensig

Génère des signaux de test (carré, impulsion, bruit, ...).

## 📝 Syntaxe

- [u, t] = gensig(type, tau)
- [u, t] = gensig(type, tau, Tf)
- [u, t] = gensig(type, tau, Tf, Ts)

## 📥 Argument d'entrée

- type - Type de signal périodique : 'sin', 'square', 'pulse'
- tau - Période : scalaire positif
- Tf - Durée : scalaire positif ou 5\*tau (par défaut)
- Ts - scalaire positif ou tau/64 (par défaut)

## 📤 Argument de sortie

- u - Signal généré : vecteur colonne.
- t - Vecteur temps : vecteur colonne.

## 📄 Description


Génère des signaux de test périodiques ou non (par ex. carré, impulsion, bruit) pour la simulation de réponses temporelles.

## 💡 Exemple



```matlab
f = figure();
tau = 3;
Tf = 6;
Ts = 0.1;

subplot(3, 1, 1)
[u,t] = gensig("sin",tau,Tf,Ts);
plot(t, u)
title('sin')

subplot(3, 1, 2)
[u,t] = gensig("square",tau,Tf,Ts);
plot(t, u)
title('square')

subplot(3, 1, 3)
[u,t] = gensig("pulse",tau,Tf,Ts);
plot(t, u)
title('pulse')

```
<img src="gensig.svg" align="middle"/>


## 🔗 Voir aussi

[lsim](../../control_system/4_time_frequency_response/lsim.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
