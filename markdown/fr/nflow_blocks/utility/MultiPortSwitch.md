# MultiPortSwitch

Route une des entrées de données vers la sortie, selon une entrée de contrôle.

## 📝 Syntaxe

- Block type: MultiPortSwitch

## 📥 Argument d'entrée

- input ports - 1 control + N data input port(s) declared.

## 📤 Argument de sortie

- output ports - 1 output port(s) declared.

## 📄 Description


Route une des entrées de données vers la sortie, selon une entrée de contrôle. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Utilitaires | 
| Type | <code>MultiPortSwitch</code> | 
| Label | Multiport Switch | 

 

<b>Description</b> 

Le port d entrée 1 est le contrôle ; les autres ports sont des entrées de données. Le contrôle est arrondi et borne au nombre de ports de données (base un), et l entrée de données sélectionnée est copiée sur la sortie élément par élément. 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/MultiPortSwitch.cpp`



## 🔗 Voir aussi

[Mux](../../nflow_blocks/utility/Mux.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
