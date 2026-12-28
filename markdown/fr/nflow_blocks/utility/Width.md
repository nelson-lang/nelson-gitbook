# Width


<p align="center">
<img src="Width.svg" width="72"/>
</p>
Sort le nombre d éléments (largeur) de son signal d entrée, sous forme scalaire.

## 📝 Syntaxe

- Type de bloc : Width

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Sort le nombre d éléments (largeur) de son signal d entrée, sous forme scalaire. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Utilitaires | 
| Type | <code>Width</code> | 
| Libellé | Width | 

  

<b>Description</b> 

Sort le nombre d'éléments du signal d'entrée sous forme de constante scalaire (Width). Aide a la modélisation / introspection, p. ex. piloter un gain ou une borne de boucle par la largeur d'un bus ou d'un vecteur. La sortie est toujours scalaire quelle que soit la largeur d'entrée. Interpréteur seul : le générateur de code aplatit les signaux vectoriels en fils scalaires avant l'émission par bloc, donc un modèle contenant un bloc width est signalé comme non générable. 

<b>Ports</b> 

<b>Entrée(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique lu par le bloc. | gauche | x=0, y=25 | 

 

<b>Sortie(s)</b> 

| Port | Rôle | Cote | Position | 
| --- | --- | --- | --- | 
| Port\_1 | Signal numérique produit par le bloc. | droite | x=80, y=25 | 

 

<b>Paramètres</b> 

| Paramètre | Valeur par défaut | 
| --- | --- | 
| *aucun* |  | 

 

<b>Caractéristiques du bloc</b> 

| Champ | Valeur |
| --- | --- |
| Type de bloc | Width | 
| Famille | Utilitaires | 
| Taille rendue | 80 x 50 | 
| Phases | ALGEBRAIC | 
| État interne ou historique | non | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- ALGEBRAIC : out = nombre d'éléments du signal d'entrée (scalaire). 

<b>Capacités étendues</b> 

Exécution native seulement (ce bloc n'est pas généré en code). 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/utility/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/routing/Width.cpp`


## 💡 Exemple

Une constante [10 20 30] (largeur 3) vers un bloc width sort 3.

```matlab
d.blocks={ struct('id','c','type','Constant','inputs',0,'outputs',1,'params',struct('Value',[10 20 30])), struct('id','wd','type','Width','inputs',1,'outputs',1,'params',struct()), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','c','to','wd','fromIndex',0,'toIndex',0), struct('from','wd','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=0.2; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[Mux](../../nflow_blocks/utility/Mux.md), [Demux](../../nflow_blocks/utility/Demux.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
