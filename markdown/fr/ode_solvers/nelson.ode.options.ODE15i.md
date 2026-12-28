# nelson.ode.options.ODE15i

Objet d'options pour le solveur ode15i.

## 📝 Syntaxe

- options = nelson.ode.options.ODE15i()
- options = nelson.ode.options.ODE15i(nom, valeur)

## 📄 Description


<b>nelson.ode.options.ODE15i</b> crée une classe d'options compatible pour la valeur de solveur <b>'ode15i'</b> utilisée par le workflow objet <b>ode</b>. 

| Groupe d'options | Noms | Rôle | 
| --- | --- | --- | 
| Pas | **InitialStep**, **MaxStep**, **MinStep** | Borne la sélection adaptative du pas. | 
| Contrôle d'erreur | **NormControl** | Bascule entre un contrôle d'erreur par composante et par norme. | 
| Méthode | **MaxOrder** | Borne l'ordre des formules de différentiation rétrograde. | 
| Conditions initiales | **ComputeConsistentInitialConditions** | Demande des **y0** et **yp0** cohérents avant l'intégration. | 
| Évaluation | **Vectorization** | Déclare la vectorisation de la fonction résiduelle par rapport à **y** et **yp**. | 
| Sortie | **OutputFcn**, **OutputSelection** | Choisit les callbacks de sortie et les composantes retournées. | 

 

La valeur de solveur <b>'ode15i'</b> utilise une méthode implicite d'ordre variable pour les problèmes résiduels totalement implicites <b>F(t,y,yp)=0</b>, y compris les équations algébro-différentielles raides. 

Les propriétés prises en charge sont <b>InitialStep</b>, <b>MaxStep</b>, <b>MinStep</b>, <b>NormControl</b>, <b>OutputFcn</b>, <b>OutputSelection</b>, <b>Vectorization</b>, <b>MaxOrder</b> et <b>ComputeConsistentInitialConditions</b>. <b>InitialStep</b>, <b>MaxStep</b> et <b>MinStep</b> sont des scalaires positifs bornant le pas adaptatif ; leur valeur par défaut est vide, ce qui laisse le solveur les choisir automatiquement. <b>NormControl</b> accepte <b>'on'</b> ou <b>'off'</b> (par défaut <b>'off'</b>) et active un contrôle d'erreur base sur la norme de la solution au lieu d'un contrôlé par composante. <b>Vectorization</b> est un tableau de cellules a deux éléments tel que {<b>'off'</b>, <b>'off'</b>} (la valeur par défaut) déclarant la vectorisation de la fonction résiduelle par rapport à <b>y</b> et <b>yp</b> ; une seule valeur <b>'on'</b> ou <b>'off'</b> s'applique aux deux arguments. <b>MaxOrder</b> est un entier entre 1 et 5 (par défaut 5) bornant l'ordre des formules. <b>ComputeConsistentInitialConditions</b> est un scalaire logique (par défaut <b>true</b>) ; quand il est activé, le solveur ajuste la valeur initiale et la pente initiale pour que le résidu soit cohérent à l'instant initial. <b>OutputFcn</b> est un handle de fonction appelé sur chaque point de sortie (par défaut vide). <b>OutputSelection</b> est un vecteur d'indices sélectionnant les composantes de la solution transmises à la fonction de sortie (par défaut vide, toutes les composantes). La valeur <b>Refine</b> par défaut pour ce solveur est 1.

## 💡 Exemple

Créer un problème résiduel totalement implicite résolu avec les options ode15i.

```matlab
options = nelson.ode.options.ODE15i('MaxOrder', 4);
problem = ode('EquationType', 'fullyimplicit', ...
  'ODEFcn', @(t,y,yp) yp + y, ...
  'InitialValue', 1, ...
  'InitialSlope', -1, ...
  'SolverOptions', options);
result = solve(problem, 0, 1)
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [ode15i](../ode_solvers/ode15i.md), [nelson.ode.options.ODE15s](../ode_solvers/nelson.ode.options.ODE15s.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
