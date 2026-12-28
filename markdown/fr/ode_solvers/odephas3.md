# odephas3

Fonction de sortie EDO pour portrait de phase 3D.

## 📝 Syntaxe

- status = odephas3(t, y, flag)

## 📄 Description


<b>odephas3</b> trace les trois premières composantes de la solution comme trajectoire de phase en trois dimensions pendant l'exécution d'un solveur EDO. 

| Flag | Moment d'appel | Valeur retournée | 
| --- | --- | --- | 
| **'init'** | Avant le début des sorties d'intégration. | **0** ou **false** pour continuer. | 
| **''** | Aux points de sortie acceptés. | **0** ou **false** pour continuer; **1** ou **true** arrête l'intégration. | 
| **'done'** | Après la fin de l'intégration. | La valeur retournée est ignorée. | 

 

La fonction accepte le protocole de callback de sortie avec <b>flag</b> égal à <b>'init'</b>, <b>''</b> ou <b>'done'</b>. Elle retourne <b>0</b> pour poursuivre l'intégration.


## 🔗 Voir aussi

[odephas2](../ode_solvers/odephas2.md), [odeplot](../ode_solvers/odeplot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
