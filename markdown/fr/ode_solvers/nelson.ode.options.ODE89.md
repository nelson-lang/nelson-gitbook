# nelson.ode.options.ODE89

Objet d'options pour le solveur ode89.

## 📝 Syntaxe

- options = nelson.ode.options.ODE89()
- options = nelson.ode.options.ODE89(nom, valeur)

## 📄 Description


<b>nelson.ode.options.ODE89</b> crée une classe d'options compatible pour la valeur de solveur <b>'ode89'</b> utilisée par le workflow objet <b>ode</b>. 

| Groupe d'options | Noms | Rôle | 
| --- | --- | --- | 
| Pas | **InitialStep**, **MaxStep**, **MinStep** | Borne la sélection adaptative du pas. | 
| Contrôle d'erreur | **NormControl** | Bascule entre un contrôle d'erreur par composante et par norme. | 
| Sortie | **OutputFcn**, **OutputSelection** | Choisit les callbacks de sortie et les composantes retournées. | 

 

La valeur de solveur <b>'ode89'</b> utilise une paire Runge-Kutta explicite d'ordre très eleve (8,9), efficace pour les problèmes non raides très réguliers résolus sur de longs intervalles avec des tolérances serrées. 

Les propriétés prises en charge sont <b>InitialStep</b>, <b>MaxStep</b>, <b>MinStep</b>, <b>NormControl</b>, <b>OutputFcn</b> et <b>OutputSelection</b>. <b>InitialStep</b>, <b>MaxStep</b> et <b>MinStep</b> sont des scalaires positifs bornant le pas adaptatif ; leur valeur par défaut est vide, ce qui laisse le solveur les choisir automatiquement. <b>NormControl</b> accepte <b>'on'</b> ou <b>'off'</b> (par défaut <b>'off'</b>) et active un contrôle d'erreur base sur la norme de la solution au lieu d'un contrôlé par composante. <b>OutputFcn</b> est un handle de fonction appelé sur chaque point de sortie (par défaut vide). <b>OutputSelection</b> est un vecteur d'indices sélectionnant les composantes de la solution transmises à la fonction de sortie (par défaut vide, toutes les composantes). La valeur <b>Refine</b> par défaut pour ce solveur est 8.

## 💡 Exemple

Créer un problème non raide résolu avec les options ode89.

```matlab
options = nelson.ode.options.ODE89('NormControl', 'on');
problem = ode('ODEFcn', @(t,y) -y, 'InitialValue', 1, ...
  'SolverOptions', options);
result = solve(problem, 0, 1)
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [ode89](../ode_solvers/ode89.md), [nelson.ode.options.ODE78](../ode_solvers/nelson.ode.options.ODE78.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
