# ode

Interface objet pour problèmes EDO.

## 📝 Syntaxe

- problem = ode(nom, valeur)
- result = solve(problem, tfinal)
- result = solve(problem, t0, tfinal)
- [f, data] = solutionFcn(problem, tfinal)

## 📄 Description


<b>ode</b> stocke un problème différentiel et les réglages utilisés par <b>solve</b> et <b>solutionFcn</b>. 

| Appel | Rôle | 
| --- | --- | 
| **solve(problem, tfinal)** | Intègre de **InitialTime** a **tfinal**. | 
| **solve(problem, t0, tfinal)** | Intègre depuis **t0**; ce temps de départ remplacé **InitialTime** pour cet appel. | 
| **solutionFcn(problem, tfinal)** | Retourne une fonction d'interpolation et l'objet résultat correspondant. | 

 

Principales propriétés de l'objet: 

| Propriété | Valeurs acceptées | Effet | 
| --- | --- | --- | 
| **EquationType** | **'standard'**, **'fullyimplicit'** | **'standard'** utilise **ODEFcn(t,y)**. **'fullyimplicit'** utilise des résidus **ODEFcn(t,y,yp)**. | 
| **Solver** | **'auto'**, **'autoswitch'**, **'nonstiff'**, **'stiff'**, noms de solveurs | Sélectionne la méthode d'intégration. **'auto'** choisit selon le type de problème. **'autoswitch'** peut redémarrer avec une méthode raide quand une raideur est détectée. | 
| **SolverOptions** | Objet d'options correspondant au solveur | Stocke les tolérances, la fonction de sortie, les bornes de pas et les réglages propres au solveur. | 
| **Parameters** | Vecteur numérique ou tableau de cellules | Passe après les arguments standards aux callbacks d'équation, d'événement, de sortie et de réponse d'événement. Un tableau de cellules est developpe en un argument par cellule. | 
| **SeparateComplexParts** | **'off'**, **'on'** | Avec **'on'**, les états complexes sont intégrés via parties réelles et imaginaires séparées, tandis que les résultats retournent a la forme complexe d'origine. | 

 

Familles de solveurs: 

| Famille | Valeurs de solveur | Notes | 
| --- | --- | --- | 
| Non raide | **'ode23'**, **'ode45'**, **'ode78'**, **'ode89'**, **'ode113'** | Pour les problèmes explicites lisses. | 
| Raide ou matrice de masse | **'ode15s'**, **'ode23s'**, **'ode23t'**, **'ode23tb'** | Pour les modes rapides amortis, les matrices de masse ou les jacobiens utiles. | 
| Totalement implicite | **'ode15i'**, **'idas'** | **'idas'** est disponible seulement quand Nelson est construit avec le backend optionnel SUNDIALS. | 
| Backend optionnel | **'cvodesnonstiff'**, **'cvodesstiff'**, **'idas'** | **NELSON\_SUNDIALS\_RUNTIME** peut valoir **OFF** pour forcer le fallback interne ou **ON** pour autoriser le backend quand il est compilé. | 



## 💡 Exemples

Utiliser InitialTime avec un temps final.

```matlab
problem = ode('ODEFcn', @(t,y) -y, 'InitialTime', 2, 'InitialValue', 1);
result = solve(problem, 3)
```
Construire une fonction d'interpolation.

```matlab
problem = ode('ODEFcn', @(t,y) -y, 'InitialValue', 1);
f = solutionFcn(problem, 1);
yhalf = f(0.5)
```
Résoudre un problème résiduel totalement implicite.

```matlab
problem = ode('EquationType', 'fullyimplicit', ...
  'ODEFcn', @(t,y,yp) yp + y, ...
  'InitialValue', 1, ...
  'InitialSlope', -1);
result = solve(problem, 1)
```
Passer des paramètres supplémentaires a une fonction de problème.

```matlab
problem = ode('ODEFcn', @(t,y,a) a .* y, ...
  'InitialValue', 1, ...
  'Parameters', 2);
result = solve(problem, 0, 1)
```
Résoudre un problème en separant les parties complexes en interne.

```matlab
problem = ode('ODEFcn', @(t,y) y .* t + 2 * 1i, ...
  'InitialValue', 1 + 1i, ...
  'SeparateComplexParts', 'on');
result = solve(problem, 0, 2)
```


## 🔗 Voir aussi

[nelson.ode.options.CVODESNonstiff](../ode_solvers/nelson.ode.options.CVODESNonstiff.md), [nelson.ode.options.CVODESStiff](../ode_solvers/nelson.ode.options.CVODESStiff.md), [nelson.ode.options.IDAS](../ode_solvers/nelson.ode.options.IDAS.md), [odeJacobian](../ode_solvers/odeJacobian.md), [odeMassMatrix](../ode_solvers/odeMassMatrix.md), [odeEvent](../ode_solvers/odeEvent.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
