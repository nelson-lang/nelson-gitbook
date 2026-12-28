# odeplot

Fonction de sortie EDO pour le trace de solution.

## 📝 Syntaxe

- status = odeplot(t, y, flag)

## 📄 Description


<b>odeplot</b> trace les composantes de la solution en fonction du temps pendant l'exécution d'un solveur EDO. 

| Flag | Moment d'appel | Valeur retournée | 
| --- | --- | --- | 
| **'init'** | Avant le début des sorties d'intégration. | **0** ou **false** pour continuer. | 
| **''** | Aux points de sortie acceptés. | **0** ou **false** pour continuer; **1** ou **true** arrête l'intégration. | 
| **'done'** | Après la fin de l'intégration. | La valeur retournée est ignorée. | 

 

La fonction accepte le protocole de callback de sortie avec <b>flag</b> égal à <b>'init'</b>, <b>''</b> ou <b>'done'</b>. Elle retourne <b>0</b> pour poursuivre l'intégration.


## 🔗 Voir aussi

[odeset](../ode_solvers/odeset.md), [odephas2](../ode_solvers/odephas2.md), [odephas3](../ode_solvers/odephas3.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
