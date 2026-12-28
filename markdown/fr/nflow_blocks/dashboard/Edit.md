# Edit


<p align="center">
<img src="Edit.svg" width="72"/>
</p>
Permet de saisir une valeur écrite dans un paramètre lié.

## 📝 Syntaxe

- Block type: Edit

## 📄 Description


Permet de saisir une valeur écrite dans un paramètre lié. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>Edit</code> | 
| Libellé | Edit | 

  

<b>Description</b> 

Le bloc Edit fournit un champ de saisie. La valeur saisie est écrite dans le paramètre lié. C est un contrôle interactif sans port de signal. 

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
| <code>Alignment</code> | Center | 
| <code>Opacity</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>Alignment</code> 
- <code>Opacity</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Edit | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 150 x 30 | 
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

[Gauge](../../nflow_blocks/dashboard/Gauge.md), [HalfGauge](../../nflow_blocks/dashboard/HalfGauge.md), [Knob](../../nflow_blocks/dashboard/Knob.md), [Lamp](../../nflow_blocks/dashboard/Lamp.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
