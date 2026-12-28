# nelson.ode.options.ODE23tb

Objet d'options pour le solveur ode23tb.

## 📝 Syntaxe

- options = nelson.ode.options.ODE23tb()
- options = nelson.ode.options.ODE23tb(nom, valeur)

## 📄 Description


<b>nelson.ode.options.ODE23tb</b> crée une classe d'options compatible pour la valeur de solveur <b>'ode23tb'</b> utilisée par le workflow objet <b>ode</b>. 

| Groupe d'options | Noms | Rôle | 
| --- | --- | --- | 
| Pas | **InitialStep**, **MaxStep**, **MinStep** | Borne la sélection adaptative du pas. | 
| Contrôle d'erreur | **NormControl** | Bascule entre un contrôle d'erreur par composante et par norme. | 
| Évaluation | **Vectorization** | Déclare que la fonction EDO accepte des matrices d'états. | 
| Sortie | **OutputFcn**, **OutputSelection** | Choisit les callbacks de sortie et les composantes retournées. | 

 

La valeur de solveur <b>'ode23tb'</b> utilise une méthode Runge-Kutta implicite combinant une étape de règle des trapezes et une étape de différentiation rétrograde, efficace pour les problèmes raides avec des tolérances grossieres. 

Les propriétés prises en charge sont <b>InitialStep</b>, <b>MaxStep</b>, <b>MinStep</b>, <b>NormControl</b>, <b>OutputFcn</b>, <b>OutputSelection</b> et <b>Vectorization</b>. <b>InitialStep</b>, <b>MaxStep</b> et <b>MinStep</b> sont des scalaires positifs bornant le pas adaptatif ; leur valeur par défaut est vide, ce qui laisse le solveur les choisir automatiquement. <b>NormControl</b> accepte <b>'on'</b> ou <b>'off'</b> (par défaut <b>'off'</b>) et active un contrôle d'erreur base sur la norme de la solution au lieu d'un contrôlé par composante. <b>Vectorization</b> accepte <b>'on'</b> ou <b>'off'</b> (par défaut <b>'off'</b>) et déclare que la fonction EDO peut évaluer plusieurs colonnes d'états à la fois. <b>OutputFcn</b> est un handle de fonction appelé sur chaque point de sortie (par défaut vide). <b>OutputSelection</b> est un vecteur d'indices sélectionnant les composantes de la solution transmises à la fonction de sortie (par défaut vide, toutes les composantes). La valeur <b>Refine</b> par défaut pour ce solveur est 1.

## 💡 Exemple

Créer un problème raide résolu avec les options ode23tb.

```matlab
options = nelson.ode.options.ODE23tb('Vectorization', 'on');
problem = ode('ODEFcn', @(t,y) -100 * y, 'InitialValue', 1, ...
  'SolverOptions', options);
result = solve(problem, 0, 1)
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [ode23tb](../ode_solvers/ode23tb.md), [nelson.ode.options.ODE23t](../ode_solvers/nelson.ode.options.ODE23t.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
