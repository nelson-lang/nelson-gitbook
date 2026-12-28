# odeprint

Fonction de sortie EDO pour la console.

## 📝 Syntaxe

- status = odeprint(t, y, flag)

## 📄 Description


<b>odeprint</b> est un callback de sortie pour les solveurs EDO. Il affiche les points de sortie acceptés et retourne <b>0</b> pour poursuivre l'intégration. 

| Flag | Moment d'appel | Valeur retournée | 
| --- | --- | --- | 
| **'init'** | Avant le début des sorties d'intégration. | **0** ou **false** pour continuer. | 
| **''** | Aux points de sortie acceptés. | **0** ou **false** pour continuer; **1** ou **true** arrête l'intégration. | 
| **'done'** | Après la fin de l'intégration. | La valeur retournée est ignorée. | 




## 🔗 Voir aussi

[odeset](../ode_solvers/odeset.md), [odeplot](../ode_solvers/odeplot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
