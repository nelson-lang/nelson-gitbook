# DiscreteIntegrator


<p align="center">
<img src="DiscreteIntegrator.svg" width="72"/>
</p>
Intègre ou accumule un signal en temps discret.

## 📝 Syntaxe

- Type de bloc: DiscreteIntegrator

## 📥 Argument d'entrée

- u - Signal numérique u (scalaire ou vecteur).
- reset - Ligne de réinitialisation externe, lorsque ExternalReset ne vaut pas none.
- x0 - Condition initiale, lorsque InitialConditionSource vaut external.

## 📤 Argument de sortie

- y - Signal numérique y.
- sat - Port de saturation, lorsque ShowSaturationPort est activé : 1 à la limite haute, -1 à la limite basse, 0 sinon.
- state - Port d’état, lorsque ShowStatePort est activé : l’état avant une réinitialisation.

## 📄 Description


Intègre ou accumule un signal en temps discret. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>DiscreteIntegrator</code> | 
| Libellé | Discrete-Time Integrator | 

  

<b>Description</b> 

Le bloc intègre (méthodes Integration, pas T = SampleTime) ou accumule (méthodes Accumulation, pas 1) son entrée, multipliée par gainval, à chaque instant d’échantillonnage. Entre deux échantillons, les sorties sont maintenues. 

Les ports d’entrée suivent l’ordre u, reset, x0 et les ports de sortie y, sat, state ; seuls les ports demandés par les paramètres sont affichés. 

Une méthode Forward Euler sans réinitialisation ni condition initiale externe répond depuis son état et rompt une boucle algébrique ; les autres configurations lisent leurs entrées courantes. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>IntegratorMethod</code> | Integration: Forward Euler | Integration: ou Accumulation: suivi de Forward Euler, Backward Euler ou Trapezoidal. | 
| <code>gainval</code> | 1 | Gain K appliqué à l’entrée. | 
| <code>InitialCondition</code> | 0 | État initial : un scalaire, ou une valeur par élément. | 
| <code>InitialConditionSource</code> | internal | internal : InitialCondition ; external : l’entrée x0, lue au premier échantillon et à chaque réinitialisation. | 
| <code>ExternalReset</code> | none | none, rising, falling, either (fronts de la ligne reset), level (tant qu’elle est non nulle, sortie maintenue à la condition initiale) ou sampled level (tant qu’elle est non nulle, l’état repart de la condition initiale). | 
| <code>LimitOutput</code> | off | on : limite la sortie et l’état à [LowerSaturationLimit, UpperSaturationLimit]. | 
| <code>UpperSaturationLimit</code> | inf | Limite haute. | 
| <code>LowerSaturationLimit</code> | -inf | Limite basse (pas au-dessus de la limite haute). | 
| <code>ShowSaturationPort</code> | off | on : ajoute la sortie sat. | 
| <code>ShowStatePort</code> | off | on : ajoute la sortie state. | 
| <code>SampleTime</code> | 1 | Période d’échantillonnage en secondes ; -1 et 0 prennent le pas de base ; inf seulement avec une méthode Accumulation. | 

 

<b>Algorithmes</b> 

- Avec h = K\*T (Integration) ou h = K (Accumulation) : Forward Euler y(n) = x(n), x(n+1) = x(n) + h\*u(n) ; Backward Euler y(n) = x(n) + h\*u(n), x(n+1) = y(n) ; Trapezoidal y(n) = x(n) + h/2\*u(n), x(n+1) = y(n) + h/2\*u(n). 
- Une réinitialisation remplace x(n) par la condition initiale avant le calcul de la sortie. 
- Une méthode, un mode de réinitialisation ou une valeur booléenne inconnus, une limite basse au-dessus de la limite haute, ou un InitialCondition dont la longueur n’est ni 1 ni la largeur du signal sont des erreurs. 

<b>Équation ou règle</b> 
$$x(n+1) = x(n) + K\,T\,u(n), \quad y(n) = x(n) \quad \text{(Forward Euler)}$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge pour C et Rust. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteIntegrator.cpp`



## 🔗 Voir aussi

[Integrator](../../nflow_blocks/continuous/Integrator.md), [UnitDelay](../../nflow_blocks/discrete/UnitDelay.md), [DiscreteTransferFcn](../../nflow_blocks/discrete/DiscreteTransferFcn.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
