# Knob


<p align="center">
<img src="Knob.svg" width="72"/>
</p>
Définit un paramètre lié en tournant un bouton rotatif.

## 📝 Syntaxe

- Block type: Knob

## 📄 Description


Définit un paramètre lié en tournant un bouton rotatif. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>Knob</code> | 
| Libellé | Knob | 

  

<b>Description</b> 

Le bloc Knob permet de définir le paramètre lié en tournant un bouton rotatif entre les limites configurées, sur une échelle linéaire ou logarithmique. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>LabelPosition</code> | Top | 
| <code>Binding</code> |  | 
| <code>ShowInitialText</code> | on | 
| <code>ScaleType</code> | Linear | 
| <code>Limits</code> | [0, -1, 100] | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>ScaleType</code> 
- <code>Limits</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Knob | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 110 x 115 | 
| Phases | aucune | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | non | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Le bloc ne déclare aucune phase de simulation; il est piloté par le tableau de bord, pas par le solveur. 
- L interaction utilisateur écrit la valeur choisie dans le paramètre lié avant ou pendant l exécution. 
- Le bloc ne déclare aucun port de signal en entrée ou sortie. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/dashboard/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/DashboardHandlers.cpp`



## 🔗 Voir aussi

[Lamp](../../nflow_blocks/dashboard/Lamp.md), [LinearGauge](../../nflow_blocks/dashboard/LinearGauge.md), [MultiStateImage](../../nflow_blocks/dashboard/MultiStateImage.md), [PushButton](../../nflow_blocks/dashboard/PushButton.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
