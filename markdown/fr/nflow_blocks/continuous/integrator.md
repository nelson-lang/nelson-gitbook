# Integrator


<p align="center">
<img src="Integrator.svg" width="192"/>
</p>
Intègre l entrée dans le temps avec bornes optionnelles.

## 📝 Syntaxe

- Block type: Integrator

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Intègre l entrée dans le temps avec bornes optionnelles. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs continus | 
| Type | <code>Integrator</code> | 
| Libellé | Integrator | 

  

<b>Description</b> 

Intègre l entrée dans le temps avec bornes optionnelles. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>InitialCondition</code> | 0 | 
| <code>ExternalReset</code> | none | 
| <code>InitialConditionSource</code> | internal | 
| <code>LowerSaturationLimit</code> | -inf | 
| <code>UpperSaturationLimit</code> | inf | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>InitialCondition</code> 
- <code>ExternalReset</code> 
- <code>InitialConditionSource</code> 
- <code>LowerSaturationLimit</code> 
- <code>UpperSaturationLimit</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Integrator | 
| Famille | Blocs continus | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT borne InitialCondition entre LowerSaturationLimit et UpperSaturationLimit. 
- OUTPUT émet l état courant. UPDATE ajoute dt \* entrée et borne le résultat. 
- Les valeurs natives par défaut pour LowerSaturationLimit et UpperSaturationLimit sont moins et plus l infini. 

<b>Équation ou règle</b> 
$$x_{k+1} = \operatorname{clamp}(x_k + dt\,u_k,\,LowerSaturationLimit,\,UpperSaturationLimit),\quad y = x$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/Integrator.cpp`



## 🔗 Voir aussi

[Derivative](../../nflow_blocks/continuous/Derivative.md), [StateSpace](../../nflow_blocks/continuous/StateSpace.md), [TransferFcn](../../nflow_blocks/continuous/TransferFcn.md), [PID1dof](../../nflow_blocks/continuous/PID1dof.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
