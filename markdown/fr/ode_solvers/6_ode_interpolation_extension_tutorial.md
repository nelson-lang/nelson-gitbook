# tutoriel interpolation extension edo

Interpoler et prolonger des solutions EDO.

## 📄 Description


Appelez un solveur avec une sortie pour obtenir une structure de solution. Cette structure stocke les pas internes acceptés; les sorties tableau comme <b>[t, y]</b> utilisent les points demandes ou raffines. Utilisez <b>deval</b> pour évaluer cette structure a d'autres instants. 

| Tâche | Appel | Notes | 
| --- | --- | --- | 
| Interpoler | **deval(sol, tq)** | Les points doivent rester dans l'intervalle de solution. | 
| Obtenir les dérivées | **[y, yp] = deval(sol, tq)** | La dérivée suit la même disposition en colonnes que **y**. | 
| Continuer | **odextend(sol, odefun, tfinal)** | Construit une nouvelle structure sur l'intervalle étendu. | 

 

Utilisez <b>odextend</b> pour continuer une intégration depuis l'état final tout en conservant les métadonnées et les événements.

## 💡 Exemples

Évaluer une solution a des points demandes.

```matlab
sol = ode45(@(t,y) -y, [0 1], 1);
values = deval(sol, [0 0.25 0.5 1])
```
Prolonger une solution.

```matlab
sol = ode45(@(t,y) -y, [0 0.5], 1);
extended = odextend(sol, @(t,y) -y, 1);
value = deval(extended, 1)
```


## 🔗 Voir aussi

[deval](../ode_solvers/deval.md), [odextend](../ode_solvers/odextend.md), [ode45](../ode_solvers/ode45.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
