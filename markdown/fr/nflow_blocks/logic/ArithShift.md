# ArithShift


<p align="center">
<img src="ArithShift.svg" width="72"/>
</p>
Décalage arithmétique de bits à gauche/droite de ShiftNumber (64 bits signes).

## 📝 Syntaxe

- Type de bloc : ArithShift

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Décalage arithmétique de bits à gauche/droite de ShiftNumber (64 bits signes). 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Logique / Opérations sur les bits | 
| Type | <code>ArithShift</code> | 
| Libellé | Shift Arithmetic | 

  

<b>Description</b> 

Décalage arithmétique de bits de l'entrée entière. <code>ShiftDirection</code> = "Left" multiplié par 2^ShiftNumber ; "Right" effectue un décalage arithmétique à droite préservant le signe (division par 2^ShiftNumber, arrondi vers moins l'infini). Les valeurs sont traitées comme entiers signes 64 bits ; le décalage à gauche passe par de l'arithmétique non signée pour rester bien défini. Élément par élément. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=90, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>ShiftDirection</code> | Left | 
| <code>ShiftNumber</code> | 1 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | ArithShift | 
| Famille | Logique / Opérations sur les bits | 
| Taille rendue | 90 x 80 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : Left -> out = x << ShiftNumber ; Right -> out = x >> ShiftNumber (arithmétique). 

<b>Équation ou règle</b> 
$$y = u \cdot 2^{\pm \text{ShiftNumber}}$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/logic/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/logic/ArithShift.cpp`


## 💡 Exemple

Décaler 5 de 3 bits à gauche donne 40.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',5)), struct('id','s','type','ArithShift','inputs',1,'outputs',1,'params',struct('ShiftDirection','Left','ShiftNumber',3)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','s','fromIndex',0,'toIndex',0), struct('from','s','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[BitwiseOperator](../../nflow_blocks/logic/BitwiseOperator.md), [ExtractBits](../../nflow_blocks/logic/ExtractBits.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
