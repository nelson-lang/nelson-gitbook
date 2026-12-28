# DotProduct

Produit scalaire de deux vecteurs d entrée.

## 📝 Syntaxe

- Block type: DotProduct

## 📥 Argument d'entrée

- input ports - 2 input port(s) declared.

## 📤 Argument de sortie

- output ports - 1 output port(s) declared.

## 📄 Description


Produit scalaire de deux vecteurs d entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Library | Blocs math | 
| Type | <code>DotProduct</code> | 
| Label | Dot Product | 

 

<b>Description</b> 

Calcule la somme sur i de a[i]\*b[i] pour les deux vecteurs d entrée et produit le résultat scalaire. 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/matrix/vectorMath.cpp`



## 🔗 Voir aussi

[Sum](../../nflow_blocks/math/Sum.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
