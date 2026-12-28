# UnitDelay


<p align="center">
<img src="UnitDelay.svg" width="192"/>
</p>
Retarde l entrée d une mise à jour.

## 📝 Syntaxe

- Block type: UnitDelay

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Retarde l entrée d une mise à jour. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs discrets | 
| Type | <code>UnitDelay</code> | 
| Libellé | Unit Delay | 

  

<b>Description</b> 

Retarde l entrée d une mise à jour. 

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

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>InitialCondition</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | UnitDelay | 
| Famille | Blocs discrets | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT stocke InitialCondition. 
- OUTPUT émet la valeur mémorisée. UPDATE stocke l entrée courante pour la prochaine phase OUTPUT. 

<b>Équation ou règle</b> 
$$y_k = u_{k-1}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/UnitDelay.cpp`



## 🔗 Voir aussi

[Delay](../../nflow_blocks/discrete/Delay.md), [Difference](../../nflow_blocks/discrete/Difference.md), [ZeroOrderHold](../../nflow_blocks/discrete/ZeroOrderHold.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
