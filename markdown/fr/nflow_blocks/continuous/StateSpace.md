# StateSpace


<p align="center">
<img src="StateSpace.svg" width="192"/>
</p>
Implémente un modèle d état continu scalaire.

## 📝 Syntaxe

- Block type: StateSpace

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Implémente un modèle d état continu scalaire. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs continus | 
| Type | <code>StateSpace</code> | 
| Libellé | State-Space | 

  

<b>Description</b> 

Implémente un modèle d état continu scalaire. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=160, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>A</code> | 1 | 
| <code>B</code> | 1 | 
| <code>C</code> | 1 | 
| <code>D</code> | 1 | 
| <code>InitialCondition</code> | 0 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>A</code> 
- <code>B</code> 
- <code>C</code> 
- <code>D</code> 
- <code>InitialCondition</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | StateSpace | 
| Famille | Blocs continus | 
| Taille graphique | 160 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT efface l état et la sortie. 
- OUTPUT émet C\*x + D\*u. UPDATE avance x par intégration d Euler x += dt\*(A\*x + B\*u). 

<b>Équation ou règle</b> 
$$\frac{dx}{dt} = A x + B u,\quad y = C x + D u$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/StateSpace.cpp`



## 🔗 Voir aussi

[TransferFcn](../../nflow_blocks/continuous/TransferFcn.md), [DiscreteStateSpace](../../nflow_blocks/discrete/DiscreteStateSpace.md), [Integrator](../../nflow_blocks/continuous/Integrator.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
