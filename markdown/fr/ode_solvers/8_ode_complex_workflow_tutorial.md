# tutoriel edo complexe

Résoudre des problèmes EDO objet avec des états complexes.

## 📄 Description


Utilisez <b>SeparateComplexParts</b> avec le workflow objet quand une équation est écrite avec des états complexes mais que l'intégration doit avancer les parties réelles et imaginaires séparément en interne. 

| Mode | Réglage | Comportement | 
| --- | --- | --- | 
| Complexe natif | **SeparateComplexParts** = **'off'** | Utilise les valeurs complexes directement quand le solveur choisi les supporte. | 
| Système réel sépare | **SeparateComplexParts** = **'on'** | Intègre les parties réelles et imaginaires comme un système réel. | 
| Forme retournée | Forme de l'état initial original. | Les résultats reprennent la disposition de l'état utilisateur. | 

 

Les fonctions utilisateur reçoivent des valeurs complexes. L'objet résultat retourne conserve aussi des tableaux complexes <b>Solution</b> et <b>EventSolution</b>. 

Le même workflow prend en charge l'interpolation avec <b>deval</b>, les objets d'événement, les fonctions de sortie, les matrices de masse, les jacobiens et les équations totalement implicites.

## 💡 Exemples

Résoudre un problème complexe scalaire.

```matlab
problem = ode('ODEFcn', @(t,y) y .* t + 2 * 1i, ...
  'InitialValue', 1 + 1i, ...
  'SeparateComplexParts', 'on');
result = solve(problem, 0, 2);
value = result.Solution(:, length(result.Time))
```
Interpoler un résultat complexe.

```matlab
problem = ode('ODEFcn', @(t,y) 1i * y, ...
  'InitialValue', 1, ...
  'SeparateComplexParts', 'on');
result = solve(problem, 0, 1);
yhalf = deval(result, 0.5)
```
Arrêter sur un événement d'état complexe.

```matlab
event = odeEvent('EventFcn', @(t,y) imag(y) - 0.5, ...
  'Response', 'stop');
problem = ode('ODEFcn', @(t,y) 1 + 1i, ...
  'InitialValue', 0, ...
  'SeparateComplexParts', 'on', ...
  'EventDefinition', event);
result = solve(problem, 0, 1);
result.EventSolution
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [odeEvent](../ode_solvers/odeEvent.md), [deval](../ode_solvers/deval.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
