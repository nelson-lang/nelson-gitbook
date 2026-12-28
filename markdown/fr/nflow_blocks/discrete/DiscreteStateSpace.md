# DiscreteStateSpace


<p align="center">
<img src="DiscreteStateSpace.svg" width="192"/>
</p>
Implémente un modèle d état discret scalaire.

## 📝 Syntaxe

- Block type: DiscreteStateSpace

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Implémente un modèle d état discret scalaire. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>DiscreteStateSpace</code> | 
| Libellé | Discrète State-Space | 

  

<b>Description</b> 

Implémente un modèle d état discret scalaire. 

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
| <code>A</code> | 1 | 
| <code>B</code> | 1 | 
| <code>C</code> | 1 | 
| <code>D</code> | 0 | 
| <code>SampleTime</code> | 0.1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>A</code> 
- <code>B</code> 
- <code>C</code> 
- <code>D</code> 
- <code>SampleTime</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DiscreteStateSpace | 
| Famille | Blocs discrets | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT remet a zéro l état, la sortie, le prochain instant et SampleTime. 
- OUTPUT émet la sortie mémorisée. UPDATE s exécute aux instants d échantillonnage. 
- A la mise à jour, y = C\*x + D\*u et x\_next = A\*x + B\*u. SampleTime : -1 (hérité) et 0 (continu) échantillonnent au pas de base, inf (constant) échantillonne une fois puis maintient ; il n'y a pas de borne inférieure. 

<b>Équation ou règle</b> 
$$y_k = Cx_k + Du_k,\quad x_{k+1} = Ax_k + Bu_k$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DiscreteStateSpace.cpp`



## 🔗 Voir aussi

[DiscreteTransferFcn](../../nflow_blocks/discrete/DiscreteTransferFcn.md), [StateSpace](../../nflow_blocks/continuous/StateSpace.md), [UnitDelay](../../nflow_blocks/discrete/UnitDelay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
