# Lamp


<p align="center">
<img src="Lamp.svg" width="72"/>
</p>
Affiche un voyant colore qui change selon un signal lié.

## 📝 Syntaxe

- Block type: Lamp

## 📄 Description


Affiche un voyant colore qui change selon un signal lié. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>Lamp</code> | 
| Libellé | Lamp | 

  

<b>Description</b> 

Le bloc Lamp affiche un voyant colore dont la couleur dépend de la valeur du signal lié. Des correspondances valeur-couleur définissent les couleurs d état; les autres valeurs utilisent la couleur par défaut. 

<b>Ports</b> 

<b>Entrée(s)</b> 

Ce bloc ne déclare aucune entrée. 

<b>Sortie(s)</b> 

Ce bloc ne déclare aucune sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>LabelPosition</code> | Hide | 
| <code>Binding</code> |  | 
| <code>ShowInitialText</code> | on | 
| <code>ColorDefault</code> | [0.7529411764705882, 0.7529411764705882, 0.7529411764705882] | 
| <code>StateColors</code> | [{"Value": 0, "Color": [0.39215686274509803, 0.8313725490196079, 0.07450980392156863]}] | 
| <code>Opacity</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>ColorDefault</code> 
- <code>StateColors</code> 
- <code>Opacity</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Lamp | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 65 x 60 | 
| Phases | INIT, AFTER\_STEP | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT réinitialise le widget a son affichage initial. 
- AFTER\_STEP échantillonne le signal lié et rafraîchit l affichage. 
- Le bloc ne fait que visualiser le signal; il ne déclare aucun port de signal en entrée ou sortie. 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/dashboard/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/DashboardHandlers.cpp`



## 🔗 Voir aussi

[LinearGauge](../../nflow_blocks/dashboard/LinearGauge.md), [MultiStateImage](../../nflow_blocks/dashboard/MultiStateImage.md), [PushButton](../../nflow_blocks/dashboard/PushButton.md), [QuarterGauge](../../nflow_blocks/dashboard/QuarterGauge.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
