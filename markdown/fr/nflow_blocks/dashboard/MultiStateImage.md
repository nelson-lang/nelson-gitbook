# MultiStateImage


<p align="center">
<img src="MultiStateImage.svg" width="72"/>
</p>
Affiche une image parmi plusieurs selon un signal lié.

## 📝 Syntaxe

- Block type: MultiStateImage

## 📄 Description


Affiche une image parmi plusieurs selon un signal lié. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>MultiStateImage</code> | 
| Libellé | MultiStateImage | 

  

<b>Description</b> 

Le bloc MultiStateImage affiche une image parmi un ensemble configuré, choisie selon la valeur du signal lié. Les valeurs sans état correspondant utilisent l image par défaut. 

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
| <code>States</code> | [{"State": 0, "Size": [0, 0], "Image": "", "Thumbnail": ""}] | 
| <code>DefaultImage</code> | {"Size": [0, 0], "Image": "", "Thumbnail": ""} | 
| <code>ScaleMode</code> | Fill with fixed aspect ratio | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>States</code> 
- <code>DefaultImage</code> 
- <code>ScaleMode</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | MultiStateImage | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 190 x 180 | 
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

[PushButton](../../nflow_blocks/dashboard/PushButton.md), [QuarterGauge](../../nflow_blocks/dashboard/QuarterGauge.md), [RadioButton](../../nflow_blocks/dashboard/RadioButton.md), [RockerSwitch](../../nflow_blocks/dashboard/RockerSwitch.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
