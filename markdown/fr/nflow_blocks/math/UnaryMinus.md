# UnaryMinus


<p align="center">
<img src="UnaryMinus.svg" width="72"/>
</p>
Inverse le signe du signal d entrée.

## 📝 Syntaxe

- Block type: UnaryMinus

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Inverse le signe du signal d entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs mathématiques | 
| Type | <code>UnaryMinus</code> | 
| Libellé | Negate | 

  

<b>Description</b> 

Inverse le signe du signal d entrée. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | left | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | right | x=80, y=40 | 

 

<b>Paramètres</b> 

Aucun paramètre de bloc n est déclaré dans le manifest. 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | UnaryMinus | 
| Famille | Blocs mathématiques | 
| Taille graphique | 80 x 80 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. L entrée 1 est requise. 
- Produit l oppose arithmétique de l entrée. 

<b>Équation ou règle</b> 
$$y = -u$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/math/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/math/UnaryMinus.cpp`



## 🔗 Voir aussi

[Gain](../../nflow_blocks/math/Gain.md), [Sum](../../nflow_blocks/math/Sum.md), [Abs](../../nflow_blocks/math/Abs.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
