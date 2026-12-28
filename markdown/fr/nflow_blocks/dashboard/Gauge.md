# Gauge


<p align="center">
<img src="Gauge.svg" width="72"/>
</p>
Affiche un signal lié sous forme d aiguille sur un cadran circulaire.

## 📝 Syntaxe

- Block type: Gauge

## 📄 Description


Affiche un signal lié sous forme d aiguille sur un cadran circulaire. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>Gauge</code> | 
| Libellé | Gauge | 

  

<b>Description</b> 

Le bloc Gauge affiche la valeur du signal lié sous forme d aiguille parcourant un cadran circulaire complet entre les limites configurées. Les couleurs d échelle mettent en évidence des plages de valeurs. 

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
| <code>ScaleColors</code> | [] | 
| <code>Limits</code> | [0, -1, 100] | 
| <code>FontColor</code> | [0, 0, 0] | 
| <code>Opacity</code> | 1 | 
| <code>ScaleDirection</code> | Clockwise | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>ScaleColors</code> 
- <code>Limits</code> 
- <code>FontColor</code> 
- <code>Opacity</code> 
- <code>ScaleDirection</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Gauge | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 125 x 140 | 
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

[HalfGauge](../../nflow_blocks/dashboard/HalfGauge.md), [Knob](../../nflow_blocks/dashboard/Knob.md), [Lamp](../../nflow_blocks/dashboard/Lamp.md), [LinearGauge](../../nflow_blocks/dashboard/LinearGauge.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
