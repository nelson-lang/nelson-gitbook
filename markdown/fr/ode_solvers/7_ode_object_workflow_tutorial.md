# tutoriel objet edo

Définir et résoudre des problèmes EDO avec des objets.

## 📄 Description


La classe <b>ode</b> stocke une définition de problème : équation, état initial, paramètres, événements, matrice de masse, Jacobien et options de solveur. 

| Propriété | Rôle | 
| --- | --- | 
| **ODEFcn**, **InitialValue** | Définit l'équation différentielle et l'état initial. | 
| **Solver**, **SolverOptions** | Sélectionne la méthode d'intégration et ses options. | 
| **EventDefinition**, **MassMatrix**, **Jacobian** | Ajoute événements, matrice de masse ou jacobien. | 
| **Sensitivity**, **DelayDefinition** | Ajoute sensibilités ou retards quand le workflow choisi le permet. | 

 

Appelez <b>solve</b> pour obtenir un objet résultat, ou <b>solutionFcn</b> pour obtenir une fonction d'interpolation et l'objet de résultat.

## 💡 Exemples

Créer un objet problème reutilisable.

```matlab
problem = ode('ODEFcn', @(t,y,rate) -rate * y, ...
  'InitialValue', 1, 'Parameters', {2});
result = solve(problem, 0, 1)
```
Utiliser solutionFcn pour interpoler.

```matlab
problem = ode('ODEFcn', @(t,y) -y, 'InitialValue', 1);
[f, result] = solutionFcn(problem, 0, 1);
f(0.5)
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [odeset](../ode_solvers/odeset.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
