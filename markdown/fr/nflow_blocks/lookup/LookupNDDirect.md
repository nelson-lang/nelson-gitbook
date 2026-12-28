# LookupNDDirect

Table de consultation directe (n-D) sans interpolation.

## 📝 Syntaxe

- Block type: LookupNDDirect

## 📥 Argument d'entrée

- input ports - 2 input port(s) declared.

## 📤 Argument de sortie

- output ports - 1 output port(s) declared.

## 📄 Description


Table de consultation directe (n-D) sans interpolation. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Tables de consultation | 
| Type | <code>LookupNDDirect</code> | 
| Label | Direct Lookup Table (n-D) | 

 

<b>Description</b> 

N entrées d indices entiers sélectionnent un élément d une Table statique column-major (mode Élément). Les tailles par dimension viennent de TableDimensions ; chaque indice est arrondi et borne (base zéro). 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/lookup/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/lookup/LookupNDDirect.cpp`



## 🔗 Voir aussi

[Lookup_n-D](../../nflow_blocks/lookup/Lookup_n-D.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
