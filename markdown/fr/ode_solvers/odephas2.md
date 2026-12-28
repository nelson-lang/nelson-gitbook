# odephas2

Fonction de sortie EDO pour portrait de phase 2D.

## 📝 Syntaxe

- status = odephas2(t, y, flag)

## 📄 Description


<b>odephas2</b> trace la deuxième composante de la solution en fonction de la première pendant l'exécution d'un solveur EDO. 

| Flag | Moment d'appel | Valeur retournée | 
| --- | --- | --- | 
| **'init'** | Avant le début des sorties d'intégration. | **0** ou **false** pour continuer. | 
| **''** | Aux points de sortie acceptés. | **0** ou **false** pour continuer; **1** ou **true** arrête l'intégration. | 
| **'done'** | Après la fin de l'intégration. | La valeur retournée est ignorée. | 

 

La fonction accepte le protocole de callback de sortie avec <b>flag</b> égal à <b>'init'</b>, <b>''</b> ou <b>'done'</b>. Elle retourne <b>0</b> pour poursuivre l'intégration.


## 🔗 Voir aussi

[odephas3](../ode_solvers/odephas3.md), [odeplot](../ode_solvers/odeplot.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
