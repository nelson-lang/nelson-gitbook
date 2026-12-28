# nelson.ode.options.ODE15s

Objet d'options pour le solveur ode15s.

## 📝 Syntaxe

- options = nelson.ode.options.ODE15s()
- options = nelson.ode.options.ODE15s(nom, valeur)

## 📄 Description


<b>nelson.ode.options.ODE15s</b> crée une classe d'options compatible pour la valeur de solveur <b>'ode15s'</b> utilisée par le workflow objet <b>ode</b>. 

| Groupe d'options | Noms | Rôle | 
| --- | --- | --- | 
| Pas | **InitialStep**, **MaxStep**, **MinStep** | Borne la sélection adaptative du pas. | 
| Contrôle d'erreur | **NormControl** | Bascule entre un contrôle d'erreur par composante et par norme. | 
| Méthode | **BDF**, **MaxOrder** | Sélectionne les formules de différentiation rétrograde et borne l'ordre de la méthode. | 
| Évaluation | **Vectorization** | Déclare que la fonction EDO accepte des matrices d'états. | 
| Sortie | **OutputFcn**, **OutputSelection** | Choisit les callbacks de sortie et les composantes retournées. | 

 

La valeur de solveur <b>'ode15s'</b> utilise une méthode multipas implicite pour les problèmes raides et les équations algébro-différentielles avec matrice de masse. 

Les propriétés prises en charge sont <b>InitialStep</b>, <b>MaxStep</b>, <b>MinStep</b>, <b>NormControl</b>, <b>OutputFcn</b>, <b>OutputSelection</b>, <b>Vectorization</b>, <b>BDF</b> et <b>MaxOrder</b>. <b>InitialStep</b>, <b>MaxStep</b> et <b>MinStep</b> sont des scalaires positifs bornant le pas adaptatif ; leur valeur par défaut est vide, ce qui laisse le solveur les choisir automatiquement. <b>NormControl</b> accepte <b>'on'</b> ou <b>'off'</b> (par défaut <b>'off'</b>) et active un contrôle d'erreur base sur la norme de la solution au lieu d'un contrôlé par composante. <b>Vectorization</b> accepte <b>'on'</b> ou <b>'off'</b> (par défaut <b>'off'</b>) et déclare que la fonction EDO peut évaluer plusieurs colonnes d'états à la fois. <b>BDF</b> accepte <b>'on'</b> ou <b>'off'</b> (par défaut <b>'off'</b>) et sélectionne les formules de différentiation rétrograde au lieu des formules de différentiation numérique par défaut. <b>MaxOrder</b> est un entier entre 1 et 5 (par défaut 5) bornant l'ordre des formules. <b>OutputFcn</b> est un handle de fonction appelé sur chaque point de sortie (par défaut vide). <b>OutputSelection</b> est un vecteur d'indices sélectionnant les composantes de la solution transmises à la fonction de sortie (par défaut vide, toutes les composantes). La valeur <b>Refine</b> par défaut pour ce solveur est 1.

## 💡 Exemple

Créer un problème raide résolu avec les options ode15s.

```matlab
options = nelson.ode.options.ODE15s('BDF', 'on', 'MaxOrder', 4);
problem = ode('ODEFcn', @(t,y) -1000 * (y - cos(t)), 'InitialValue', 0, ...
  'SolverOptions', options);
result = solve(problem, 0, 1)
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [ode15s](../ode_solvers/ode15s.md), [nelson.ode.options.ODE23s](../ode_solvers/nelson.ode.options.ODE23s.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
