# RotarySwitch


<p align="center">
<img src="RotarySwitch.svg" width="72"/>
</p>
Sélectionne un état parmi plusieurs via un sélecteur rotatif.

## 📝 Syntaxe

- Block type: RotarySwitch

## 📄 Description


Sélectionne un état parmi plusieurs via un sélecteur rotatif. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>RotarySwitch</code> | 
| Libellé | Rotary Switch | 

  

<b>Description</b> 

Le bloc Rotary Switch sélectionne un état parmi plusieurs configurés via un sélecteur rotatif et écrit la valeur choisie dans le paramètre lié. 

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
| <code>States</code> | [{"Value": 0, "Label": "Off"}, {"Value": 1, "Label": "Low"}, {"Value": 2, "Label": "Medium"}, {"Value": 3, "Label": "High"}] | 
| <code>UseEnumeratedDataType</code> | off | 
| <code>EnumeratedDataType</code> |  | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>States</code> 
- <code>UseEnumeratedDataType</code> 
- <code>EnumeratedDataType</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | RotarySwitch | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 125 x 100 | 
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

[Slider](../../nflow_blocks/dashboard/Slider.md), [SliderSwitch](../../nflow_blocks/dashboard/SliderSwitch.md), [ToggleSwitch](../../nflow_blocks/dashboard/ToggleSwitch.md), [CallbackButton](../../nflow_blocks/dashboard/CallbackButton.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
