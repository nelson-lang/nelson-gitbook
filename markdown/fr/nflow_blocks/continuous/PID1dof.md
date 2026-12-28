# PID1dof


<p align="center">
<img src="PID1dof.svg" width="192"/>
</p>
Le contrôleur PID du standard de fait, en temps continu ou discret, avec limites de sortie et anti-windup.

## 📝 Syntaxe

- Type de bloc: PID1dof

## 📥 Argument d'entrée

- e - Signal d’erreur (scalaire ou vecteur).

## 📤 Argument de sortie

- u - Signal de commande.

## 📄 Description


Le contrôleur PID du standard de fait, en temps continu ou discret, avec limites de sortie et anti-windup. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs continus | 
| Type | <code>PID1dof</code> | 
| Libellé | PID | 

  

<b>Description</b> 

Le contrôleur PID du standard de fait en un seul type de bloc : TimeDomain choisit le contrôleur en temps continu ou en temps discret. Controller garde les termes, Form les combine. 

En temps continu, l’intégrateur et le filtre de la dérivée sont des états continus sous un solveur. Sans solveur (boucle à pas fixe), le bloc prend la forme discrète au pas de base : intégrateur Backward Euler, filtre Forward Euler. 

Le bloc transmet directement son entrée avec un terme P ou dérivé et, en temps discret, avec un intégrateur Backward Euler ou trapézoïdal ; une intégrale discrète Forward Euler répond depuis son état et rompt une boucle algébrique. 

Changement de sémantique (2.0.0) : le bloc antérieur bornait l’intégrale avec LowerSaturationLimit et UpperSaturationLimit ; elles bornent désormais la sortie, quand LimitOutput est à on, comme dans le standard de fait. Le bloc antérieur lisait aussi un P, I ou N absent comme 0. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | Description | 
| --- | --- | --- | 
| <code>Controller</code> | PID | Termes du contrôleur : PID, PI, PD, P ou I. | 
| <code>Form</code> | Parallel | Parallel : P + I/s + D N/(1 + N/s). Ideal : P (1 + I/s + D N/(1 + N/s)) ; les voies intégrale et dérivée lisent alors P e. | 
| <code>TimeDomain</code> | Continuous-time | Continuous-time ou Discrete-time. | 
| <code>SampleTime</code> | -1 | Temps discret seulement : la période d’échantillonnage en secondes (texte évalué), ou -1 pour hériter du pas de base du modèle. Le bloc s’exécute à ses propres instants d’échantillonnage, y compris dans un sous-système, et maintient sa sortie entre eux. | 
| <code>IntegratorMethod</code> | Forward Euler | Temps discret : Forward Euler Ts/(z-1), Backward Euler Ts z/(z-1) ou Trapezoidal Ts/2 (z+1)/(z-1) à la place de 1/s pour l’intégrateur. | 
| <code>FilterMethod</code> | Forward Euler | Temps discret : le même choix pour le filtre de la dérivée. | 
| <code>P</code> | 1 | Gain proportionnel. | 
| <code>I</code> | 1 | Gain intégral. | 
| <code>D</code> | 0 | Gain dérivé. | 
| <code>N</code> | 100 | Coefficient du filtre de la dérivée. 0 (ou inf) : pas de filtre, le terme dérivé vaut D (e(k) - e(k-1)) / Ts (extension conservée pour les modèles des versions antérieures). Négatif : erreur. | 
| <code>InitialConditionForIntegrator</code> | 0 | Valeur initiale de la sortie de l’intégrateur (unités de la sortie) : un scalaire ou une valeur par élément. | 
| <code>InitialConditionForFilter</code> | 0 | Valeur initiale de l’état du filtre ; sans filtre, la valeur initiale de D e(k-1)/Ts. | 
| <code>LimitOutput</code> | off | on : la sortie est limitée à [LowerSaturationLimit, UpperSaturationLimit]. | 
| <code>UpperSaturationLimit</code> | inf | Limite haute de la sortie. | 
| <code>LowerSaturationLimit</code> | -inf | Limite basse de la sortie (pas au-dessus de la limite haute). | 
| <code>AntiWindupMode</code> | none | Avec LimitOutput à on : none, back-calculation (Kb (ysat - y) est ajouté à l’entrée de l’intégrateur) ou clamping (l’intégration s’arrête tant que la sortie sature et que l’entrée de l’intégrateur a le signe de la saturation). Sans LimitOutput il n’a pas d’effet. | 
| <code>Kb</code> | 1 | Gain du back-calculation. | 

 

<b>Algorithmes</b> 

- e\_in = P e dans la forme idéale (avec un terme P), e sinon. Dérivée : d = N (D e\_in - x\_F), x\_F' = d. Intégrale : x\_I' = v, v = I e\_in, plus Kb (ysat - y) en back-calculation, ou 0 tant que le clamping s’applique. y = P e + x\_I + d, puis ysat = y limité quand LimitOutput est à on. 
- En temps discret, avec c = 0, Ts ou Ts/2 (Forward Euler, Backward Euler, Trapezoidal) : d = N (D e\_in - x\_F) / (1 + N c\_F), x\_F devient x\_F + Ts d ; la sortie de l’intégrale vaut x\_I + c\_I v et x\_I devient x\_I + Ts v. La boucle du back-calculation à travers c\_I v est résolue exactement. 
- Un Controller, une Form, un TimeDomain, une méthode ou un AntiWindupMode inconnus, un LimitOutput qui n’est pas un booléen, un N négatif, une limite basse au-dessus de la limite haute, une SampleTime discrète ni positive finie ni -1, ou une condition initiale dont la longueur n’est ni 1 ni la largeur du signal est une erreur. 

<b>Équation ou règle</b> 
$$C(s) = P + \frac{I}{s} + D\,\frac{N}{1 + N\frac{1}{s}} \quad \text{(Parallel)}$$
 
$$C(s) = P\left(1 + \frac{I}{s} + D\,\frac{N}{1 + N\frac{1}{s}}\right) \quad \text{(Ideal)}$$
 
$$\frac{1}{s} \rightarrow \frac{T_s}{z-1},\ \frac{T_s\,z}{z-1},\ \frac{T_s}{2}\,\frac{z+1}{z-1} \quad \text{(Forward Euler, Backward Euler, Trapezoidal)}$$
 

<b>Capacités étendues</b> 

Génération de code : prise en charge en C et en Rust (signal scalaire). Un PID en temps continu rejoint le second membre RK4 / Dormand-Prince ; avec une dérivée non filtrée (N = 0), ou en temps discret, son état change une fois par pas et le pas généré du modèle prend l’émission Euler. 

<b>Sources de l’implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/PID1dof.cpp`



## 🔗 Voir aussi

[Integrator](../../nflow_blocks/continuous/Integrator.md), [DiscreteIntegrator](../../nflow_blocks/discrete/DiscreteIntegrator.md), [Derivative](../../nflow_blocks/continuous/Derivative.md), [Gain](../../nflow_blocks/math/Gain.md), [Sum](../../nflow_blocks/math/Sum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 2.0.0   | Le PID complet du standard de fait : Controller, Form, TimeDomain, SampleTime, IntegratorMethod, FilterMethod, conditions initiales, LimitOutput, AntiWindupMode, Kb. Les limites de saturation bornent la sortie (elles bornaient l’intégrale). Nouvelle valeur par défaut N = 100. |

<!--
## 👤 Auteur

Allan CORNET
-->
