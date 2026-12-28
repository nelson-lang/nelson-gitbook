# CounterFree-Running


<p align="center">
<img src="CounterFree-Running.svg" width="72"/>
</p>
Compteur incremental libre, replie modulo 2^NumBits.

## 📝 Syntaxe

- Type de bloc : CounterFree-Running

## 📥 Argument d'entrée

- ports d'entrée - Aucun port d entrée (ce bloc n en a aucun).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Compteur incremental libre, replie modulo 2^NumBits. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Source | 
| Type | <code>CounterFree-Running</code> | 
| Libellé | Counter Free-Running | 

  

<b>Description</b> 

Un compteur incremental libre sans entrée. Démarre a 0 et s'incrémente de 1 à chaque pas d'échantillonnage, repliant a 0 après 2^<code>NumBits</code> - 1 (arithmétique modulo non signée). Le compte courant est émis avant l'incrément du pas, donc le premier échantillon vaut 0. 

<b>Ports</b> 

Ce bloc n'a aucun port d'entrée. 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>NumBits</code> | 16 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | CounterFree-Running | 
| Famille | Source | 
| Taille rendue | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| État interne ou historique | oui | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : out = count. UPDATE : count = (count + 1) mod 2^NumBits. 

<b>Équation ou règle</b> 
$$y_k = k \bmod 2^{\text{NumBits}}$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/source/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/source/CounterFree-Running.cpp`


## 💡 Exemple

Un compteur 2 bits parcourt 0,1,2,3,0,1,...

```matlab
d.blocks={ struct('id','c','type','CounterFree-Running','inputs',0,'outputs',1,'params',struct('NumBits',2)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[CounterLimited](../../nflow_blocks/source/CounterLimited.md), [RepeatingSequenceStair](../../nflow_blocks/source/RepeatingSequenceStair.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
