# nelson.ode.options.CVODESNonstiff

Objet d'options pour le solveur CVODES Adams optionnel.

## 📝 Syntaxe

- options = nelson.ode.options.CVODESNonstiff()
- options = nelson.ode.options.CVODESNonstiff(nom, valeur)

## 📄 Description


<b>nelson.ode.options.CVODESNonstiff</b> crée un objet d'options pour la valeur de solveur <b>'cvodesnonstiff'</b> utilisée par le workflow objet <b>ode</b>. 

| Groupe d'options | Noms | Rôle | 
| --- | --- | --- | 
| Pas et tolérances | **InitialStep**, **MaxStep**, **MinStep**, **RelTol**, **AbsTol**, **MaxOrder** | Contrôle l'intégration Adams adaptative. | 
| Sortie | **Refine**, **OutputFcn**, **OutputSelection** | Choisit les points retournés et les callbacks de sortie optionnels. | 
| Algèbre linéaire | **LinearSolver**, **Preconditioner** | Choisit le support dense, itératif ou sparse disponible et le preconditionnement. | 
| Disponibilité | **'cvodesnonstiff'** | Utilise le backend Adams optionnel quand il est compilé et active. | 

 

Cette valeur de solveur est disponible uniquement quand Nelson est construit avec le backend optionnel SUNDIALS. Elle utilise CVODES avec la méthode Adams pour les problèmes EDO standards non raides. 

Les options prises en charge incluent <b>InitialStep</b>, <b>MaxStep</b>, <b>MinStep</b>, <b>RelTol</b>, <b>AbsTol</b>, <b>Refine</b>, <b>NormControl</b>, <b>OutputFcn</b>, <b>OutputSelection</b>, <b>Vectorization</b>, <b>MaxOrder</b>, <b>LinearSolver</b> et <b>Preconditioner</b>. <b>OutputFcn</b> est appelée sur les points de sortie retournés par le backend. <b>LinearSolver</b> accepte les valeurs SUNDIALS denses, iteratives et directes creuses optionnelles quand la bibliothèque correspondante est disponible. <b>Preconditioner</b> accepte <b>'auto'</b>, <b>'none'</b>, <b>'jacobi'</b>, <b>'banded'</b> ou <b>'ilu0'</b>. Avec un <b>JPattern</b> creux, <b>'ilu0'</b> construit un préconditionneur LU incomplet creux compact sans workspace dense.

## 💡 Exemple

Créer un problème CVODES non raide.

```matlab
options = nelson.ode.options.CVODESNonstiff('RelTol', 1e-6);
problem = ode('ODEFcn', @(t,y) -y, 'InitialValue', 1, ...
  'SolverOptions', options);
result = solve(problem, 0, 1)
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [nelson.ode.options.CVODESStiff](../ode_solvers/nelson.ode.options.CVODESStiff.md), [nelson.ode.options.IDAS](../ode_solvers/nelson.ode.options.IDAS.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
