# Concatenate


<p align="center">
<img src="Concatenate.svg" width="72"/>
</p>
Concatène les signaux d'entrée selon une dimension sélectionnée.

## 📝 Syntaxe

- Type de bloc : Concatenate

## 📄 Description


Le bloc <b>Concatenate</b> assemble tous les signaux d'entrée selon <b>ConcatenateDimension</b>. La dimension 1 assemble les lignes, la dimension 2 les colonnes et les valeurs supérieures utilisent une dimension supplémentaire. 

Toutes les dimensions autres que la dimension de concaténation doivent être compatibles.  

<b>Extended Capabilities</b> 

<b>Implémentation Sources</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/Concatenate.cpp`

