# DashboardDisplay


<p align="center">
<img src="DashboardDisplay.svg" width="72"/>
</p>
Affiche la valeur courante d un signal lié sous forme de texte.

## 📝 Syntaxe

- Block type: DashboardDisplay

## 📄 Description


Affiche la valeur courante d un signal lié sous forme de texte. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>DashboardDisplay</code> | 
| Libellé | Display | 

  

<b>Description</b> 

Le bloc Display affiche la valeur instantanée du signal lié sous forme de texte, selon le format numérique choisi. Il se met à jour après chaque pas de simulation. 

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
| <code>Format</code> | short | 
| <code>Alignment</code> | Center | 
| <code>Opacity</code> | 1 | 
| <code>Layout</code> | Préserve dimensions | 
| <code>FormatString</code> | %d | 
| <code>GridColor</code> | [0.502, 0.502, 0.502] | 
| <code>ShowGrid</code> | on | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>Format</code> 
- <code>Alignment</code> 
- <code>Opacity</code> 
- <code>Layout</code> 
- <code>FormatString</code> 
- <code>GridColor</code> 
- <code>ShowGrid</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DashboardDisplay | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 180 x 40 | 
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

[Edit](../../nflow_blocks/dashboard/Edit.md), [Gauge](../../nflow_blocks/dashboard/Gauge.md), [HalfGauge](../../nflow_blocks/dashboard/HalfGauge.md), [Knob](../../nflow_blocks/dashboard/Knob.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
