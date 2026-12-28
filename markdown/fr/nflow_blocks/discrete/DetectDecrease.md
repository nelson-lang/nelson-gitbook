# DetectDecrease


<p align="center">
<img src="DetectDecrease.svg" width="72"/>
</p>
Sort 1 quand l entrée diminue strictement par rapport au pas précédent.

## 📝 Syntaxe

- Type de bloc : DetectDecrease

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Sort 1 quand l entrée diminue strictement par rapport au pas précédent. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Discret | 
| Type | <code>DetectDecrease</code> | 
| Libellé | Detect Decrease | 

  

<b>Description</b> 

Sort 1 à tout pas ou l'entrée est strictement inférieure à sa valeur au pas précédent, sinon 0. <code>InitialCondition</code> initialise la valeur avant le premier pas. Avec état ; élément par élément. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=40 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=40 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| <code>InitialCondition</code> | 0 | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | DetectDecrease | 
| Famille | Discret | 
| Taille rendue | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| État interne ou historique | oui | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : out = (u < prev) ? 1 : 0. UPDATE : prev = u. 

<b>Équation ou règle</b> 
$$y_k = [\,u_k < u_{k-1}\,]$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DetectDecrease.cpp`


## 💡 Exemple

Une rampe descendante (pente -1) donne 1 à chaque pas après le premier.

```matlab
d.blocks={ struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',-1)), struct('id','dd','type','DetectDecrease','inputs',1,'outputs',1,'params',struct('InitialCondition',0)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','dd','fromIndex',0,'toIndex',0), struct('from','dd','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[DetectIncrease](../../nflow_blocks/discrete/DetectIncrease.md), [DetectChange](../../nflow_blocks/discrete/DetectChange.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
