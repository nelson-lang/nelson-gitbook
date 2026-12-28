# CallbackButton


<p align="center">
<img src="CallbackButton.svg" width="72"/>
</p>
Exécute un rappel et écrit une valeur lorsqu on clique.

## 📝 Syntaxe

- Block type: CallbackButton

## 📄 Description


Exécute un rappel et écrit une valeur lorsqu on clique. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs tableau de bord | 
| Type | <code>CallbackButton</code> | 
| Libellé | Callback Button | 

  

<b>Description</b> 

Le bloc Callback Button exécute la fonction de rappel configurée lorsqu on clique et peut écrire une valeur dans le paramètre lié. Utile pour declencher des actions scriptées depuis le tableau de bord. 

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
| <code>ShowInitialText</code> | off | 
| <code>ButtonText</code> | Callback Button | 
| <code>ButtonType</code> | Momentary | 
| <code>ClickFcn</code> |  | 
| <code>OnValue</code> | 1 | 
| <code>PressDelay</code> | 500 | 
| <code>PressFcn</code> |  | 
| <code>RepeatInterval</code> | 0 | 
| <code>AutoActivate</code> | true | 
| <code>fixedAspectRatio</code> | off | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LabelPosition</code> 
- <code>Binding</code> 
- <code>ShowInitialText</code> 
- <code>ButtonText</code> 
- <code>ButtonType</code> 
- <code>ClickFcn</code> 
- <code>OnValue</code> 
- <code>PressDelay</code> 
- <code>PressFcn</code> 
- <code>RepeatInterval</code> 
- <code>AutoActivate</code> 
- <code>fixedAspectRatio</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | CallbackButton | 
| Famille | Blocs tableau de bord | 
| Taille graphique | 110 x 35 | 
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

[CheckBox](../../nflow_blocks/dashboard/CheckBox.md), [ComboBox](../../nflow_blocks/dashboard/ComboBox.md), [DashboardScope](../../nflow_blocks/dashboard/DashboardScope.md), [DashboardDisplay](../../nflow_blocks/dashboard/DashboardDisplay.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
