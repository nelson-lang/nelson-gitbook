# ManualSwitch


<p align="center">
<img src="ManualSwitch.svg" width="72"/>
</p>
Produit l une de deux valeurs configurées depuis state.

## 📝 Syntaxe

- Block type: ManualSwitch

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Produit l une de deux valeurs configurées depuis state. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs utilitaires | 
| Type | <code>ManualSwitch</code> | 
| Libellé | Toggle Switch | 

  

<b>Description</b> 

Produit l une de deux valeurs configurées depuis state. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=25 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>State</code> | 0 | 
| <code>OnLabel</code> | ON | 
| <code>OffLabel</code> | OFF | 
| <code>OnValue</code> | 1 | 
| <code>OffValue</code> | 0 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>State</code> 
- <code>OnLabel</code> 
- <code>OffLabel</code> 
- <code>OnValue</code> 
- <code>OffValue</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | ManualSwitch | 
| Famille | Blocs utilitaires | 
| Taille graphique | 80 x 50 | 
| Phases | OUTPUT | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc OUTPUT sans entrée. 
- State non nul produit OnValue; State nul produit OffValue. 
- OnLabel et OffLabel modifient seulement les libellés UI. 

<b>Équation ou règle</b> 
$$y = \begin{cases} OnValue, & State \ne 0 \\ OffValue, & State = 0 \end{cases}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/ManualSwitch.cpp`



## 🔗 Voir aussi

[Switch](../../nflow_blocks/utility/Switch.md), [Constant](../../nflow_blocks/source/Constant.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
