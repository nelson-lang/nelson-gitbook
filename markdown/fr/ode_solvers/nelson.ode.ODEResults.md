# nelson.ode.ODEResults

Objet résultat retourné par solve sur un objet ode.

## 📝 Syntaxe

- result = solve(problem, tfinal)
- result = solve(problem, t0, tfinal)
- result = nelson.ode.ODEResults(sol)

## 📄 Description


<b>nelson.ode.ODEResults</b> stocke le résultat d'une intégration réalisée avec le workflow objet <b>ode</b>. L'appel de <b>solve</b> sur un objet <b>ode</b> retourne une instance de cette classe. 

| Propriété | Contenu | 
| --- | --- | 
| **Time** | Vecteur ligne des points de temps de l'intégration. | 
| **Solution** | Matrice des valeurs de la solution, une ligne par composante et une colonne par point de temps. | 
| **Sensitivity** | Valeurs de sensibilité lorsqu'une analyse de sensibilité est demandée, vide sinon. | 
| **EventTime** | Instants auxquels des événements ont été détectés, vide lorsqu'aucune fonction d'événement n'est définie. | 
| **EventSolution** | Valeurs de la solution aux événements détectés. | 
| **EventIndex** | Indices des fonctions d'événement déclenchées. | 
| **EventSensitivity** | Valeurs de sensibilité aux événements détectés, vide sinon. | 
| **AdjointGradient** | Gradient calculé par analyse de sensibilité adjointe, vide sinon. | 

 

La classe porte aussi les propriétés cachées <b>RawSolution</b> (la structure de solution sous-jacente, utilisable avec <b>deval</b> et <b>odextend</b>), <b>SolutionValues</b> (la transposée de <b>Solution</b>, une ligne par point de temps) et <b>Stats</b> (les statistiques du solveur lorsqu'elles sont disponibles). 

Le constructeur <b>nelson.ode.ODEResults(sol)</b> construit un objet résultat à partir d'une structure de solution comportant au moins les champs <b>x</b> et <b>y</b>, telle que la structure retournée par les fonctions solveurs. Les propriétés d'événement et de sensibilité sont remplies à partir des champs optionnels <b>xe</b>, <b>ye</b>, <b>ie</b>, <b>sensitivity</b>, <b>eventSensitivity</b> et <b>adjointGradient</b>. Appele sans argument, le constructeur retourne un objet dont toutes les propriétés sont vides.

## 💡 Exemple

Résoudre un problème et inspecter l'objet résultat.

```matlab
problem = ode('ODEFcn', @(t,y) -y, 'InitialValue', 1);
result = solve(problem, 0, 2);
class(result)
result.Time(end)
result.Solution(:, end)
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [deval](../ode_solvers/deval.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
