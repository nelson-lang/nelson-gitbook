# Stop


<p align="center">
<img src="Stop.svg" width="72"/>
</p>
Termine le run à la fin du pas ou son entrée devient non nulle pour la première fois.

## 📝 Syntaxe

- Type de bloc : Stop

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - Aucun port de sortie (ce bloc n en possède aucun).

## 📄 Description


Termine le run à la fin du pas ou son entrée devient non nulle pour la première fois. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Puits | 
| Type | <code>Stop</code> | 
| Libellé | Stop | 

  

<b>Description</b> 

Arrête la simulation à la fin du pas ou son entrée devient non nulle pour la première fois, en positionnant <code>SimCtx::stopRequested</code> (respecte par la boucle à pas fixe et par la boucle solveur). Typiquement piloté par un bloc de comparaison ou de test d'intervalle pour arrêter sur condition. Une entrée, aucune sortie ; natif seulement. 

Enregistre en phase AFTER\_STEP afin d'observer les sorties stabilisées de chaque pas avant de décider d'arrêter. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=20 | 

 

Ce bloc n'a aucun port de sortie. 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| *none* |  | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Stop | 
| Famille | Puits | 
| Taille rendue | 40 x 40 | 
| Phases | AFTER\_STEP | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- AFTER\_STEP : si un élément d'entrée != 0, positionner stopRequested = true. 

<b>Capacités étendues</b> 

Exécution native seulement (ce bloc n'est pas généré en code). 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/sink/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/sink/Stop.cpp`


## 💡 Exemple

Arrêter le run dès qu'une source échelon s'active a t = 0.45.

```matlab
d.blocks={ struct('id','s','type','Step','inputs',0,'outputs',1,'params',struct('Time',0.45)), struct('id','stop','type','Stop','inputs',1,'outputs',0,'params',struct()), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','s','to','stop','fromIndex',0,'toIndex',0), struct('from','s','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[CompareToConstant](../../nflow_blocks/logic/CompareToConstant.md), [IntervalTest](../../nflow_blocks/logic/IntervalTest.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
