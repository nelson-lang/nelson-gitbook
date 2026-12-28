# DeadZone


<p align="center">
<img src="DeadZone.svg" width="192"/>
</p>
Supprime les valeurs dans une zone morte.

## 📝 Syntaxe

- Block type: DeadZone

## 📥 Argument d'entrée

- input ports - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- output ports - 1 port(s) de sortie déclare(s).

## 📄 Description


Supprime les valeurs dans une zone morte. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Blocs non linéaires | 
| Type | <code>DeadZone</code> | 
| Libellé | Dead Zone | 

  

<b>Description</b> 

Supprime les valeurs dans une zone morte. 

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

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>LowerValue</code> | -1 | 
| <code>UpperValue</code> | 1 | 

 

<b>Clés de l inspecteur</b> 

Ces clés sérialisées sont exposées par l inspecteur du bloc. 

- <code>LowerValue</code> 
- <code>UpperValue</code> 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DeadZone | 
| Famille | Blocs non linéaires | 
| Taille graphique | 80 x 80 | 
| Phases | ALGEBRAIC | 
| Traversée directe | oui | 
| État ou historique interne | non observé dans le code documente | 
| Type de données signaux | valeurs numériques double | 

 

<b>Algorithmes</b> 

- Bloc algébrique. Le premier port d entrée est requis. 
- Les entrées sous LowerValue produisent u - LowerValue, celles au-dessus de UpperValue produisent u - UpperValue, et les valeurs dans la bande produisent 0. 

<b>Équation ou règle</b> 
$$y = 0\quad \mathrm{for}\quad LowerValue \le u \le UpperValue$$
 

<b>Capacités et limites</b> 

La page décrit le comportement runtime natif observé dans les sources C++ du module. Les phases déclarées indiquent quand le moteur de simulation appelle le bloc. 

Génération de code : prise en charge pour C et Rust. 

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/nonlinear/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/nonlinear/DeadZone.cpp`



## 🔗 Voir aussi

[Saturate](../../nflow_blocks/nonlinear/Saturate.md), [Backlash](../../nflow_blocks/nonlinear/Backlash.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
