# Derivative


<p align="center">
<img src="Derivative.svg" width="192"/>
</p>
Estime la dérivée temporelle d une entrée.

## 📝 Syntaxe

- Block type: Derivative

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Estime la dérivée temporelle d une entrée. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs continus | 
| Type | <code>Derivative</code> | 
| Libellé | Derivative | 

  

<b>Description</b> 

Estime la dérivée temporelle d une entrée. 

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
| Type de bloc | Derivative | 
| Famille | Blocs continus | 
| Taille graphique | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| Traversée directe | voir Algorithmes | 
| État ou historique interne | oui | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- INIT efface l entrée précédente et la sortie dérivée. 
- OUTPUT émet la dérivée mémorisée. UPDATE calcule (u - précédent) / dt et stocke u. 
- Si dt n est pas positif, la mise à jour utilise 0. 

<b>Équation ou règle</b> 
$$y_k = \frac{u_k - u_{k-1}}{dt}$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/continuous/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/continuous/Derivative.cpp`



## 🔗 Voir aussi

[Integrator](../../nflow_blocks/continuous/Integrator.md), [hpf](../../nflow_blocks/continuous/hpf.md), [lpf](../../nflow_blocks/continuous/lpf.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
