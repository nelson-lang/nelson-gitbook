# odeSensitivity

Objet de définition des sensibilités pour les workflows EDO.

## 📝 Syntaxe

- S = odeSensitivity()
- S = odeSensitivity(name, value)

## 📄 Description


<b>odeSensitivity</b> stocke les réglages de sensibilité pour le workflow objet <b>ode</b>. Nelson résout les sensibilités directes avant pour les problèmes explicites et totalement implicites avec un vecteur numérique de paramètres. 

| Objet | Rôle | Utilisé par | 
| --- | --- | --- | 
| **odeSensitivity** | Stocke une définition reutilisable pour le workflow objet **ode**. | La propriété correspondante de **ode** et **solve**. | 
| Validation | Vérifie les noms et formes supportés au moment de la construction. | Les tests et erreurs restent explicites avant intégration. | 

 

Quand le backend SUNDIALS optionnel est disponible, <b>cvodesnonstiff</b>, <b>cvodesstiff</b> et <b>idas</b> utilisent le support natif des sensibilités directes avant pour les problèmes sans callback d'événement. <b>cvodesnonstiff</b>, <b>cvodesstiff</b> et <b>idas</b> prennent aussi en charge les gradients adjoints pour les objectifs finals scalaires et les objectifs intégraux scalaires optionnels. 

Le résultat direct <b>Sensitivity</b> est un tableau dimensions état-par-paramètre-par-temps. Les localisations d'événements sans callback renseignent aussi <b>EventSensitivity</b>. Le résultat adjoint est <b>AdjointGradient</b>, un vecteur ligne ordonne comme <b>ParameterIndices</b>. Les fonctions de sortie reçoivent seulement l'état physique. Les matrices de masse, contraintes d'état non négatif et équations a retard sont supportées pour les sensibilités directes explicites. Les callbacks d'événement, parties complexes séparées, fonctions de sortie retardées et adjoints retardes ne sont pas encore pris en charge. 

<b>Method</b> vaut <b>direct</b> par défaut. La valeur <b>forward</b> est acceptée comme alias de <b>direct</b>. Avec <b>Method</b> égal à <b>adjoint</b>, fournissez <b>ObjectiveFcn</b>, <b>QuadratureFcn</b>, ou les deux. Ces fonctions sont appelées comme <b>f(t,y,p)</b> et doivent retourner un scalaire réel. <b>ObjectiveTime</b> est réservé aux objectifs au temps final et doit correspondre au temps final de résolution quand il est fourni. <b>AdjointRelativeTolerance</b> et <b>AdjointAbsoluteTolerance</b> remplacent les tolérances du problème backward.

## 💡 Exemples


```matlab
F = ode('ODEFcn', @(t,y,p) p(1) * y, ...
  'InitialValue', 1, ...
  'Parameters', 2, ...
  'Sensitivity', odeSensitivity('ParameterIndices', 1));
R = solve(F, 0, 0.2);
Sfinal = R.Sensitivity(1, 1, length(R.Time))
```

```matlab
F = ode('ODEFcn', @(t,y,p) p(1), ...
  'InitialValue', 0, ...
  'Parameters', 2, ...
  'Sensitivity', odeSensitivity(), ...
  'EventDefinition', odeEvent('EventFcn', @(t,y) y - 0.5, 'Response', 'stop'));
R = solve(F, 0, 1);
R.EventSensitivity(1, 1, 1)
```

```matlab
F = ode('EquationType', 'fullyimplicit', ...
  'ODEFcn', @(t,y,yp,p) yp + p(1) * y, ...
  'InitialValue', 1, ...
  'InitialSlope', -2, ...
  'Parameters', 2, ...
  'Sensitivity', odeSensitivity());
R = solve(F, 0, 0.2);
Sfinal = R.Sensitivity(1, 1, length(R.Time))
```

```matlab
F = ode('ODEFcn', @(t,y,p) p(1) * y, ...
  'InitialValue', 1, ...
  'Parameters', 2, ...
  'Sensitivity', odeSensitivity('Method', 'adjoint', ...
    'ObjectiveFcn', @(t,y,p) y(1)), ...
  'Solver', 'cvodesnonstiff');
R = solve(F, 0, 0.5);
R.AdjointGradient
```


## 🔗 Voir aussi

[ode](../ode_solvers/ode.md), [odeJacobian](../ode_solvers/odeJacobian.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
