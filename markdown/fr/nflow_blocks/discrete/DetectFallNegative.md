# DetectFallNegative


<p align="center">
<img src="DetectFallNegative.svg" width="192"/>
</p>
Sort 1 au pas ou l entrée passe de >= 0 a < 0.

## 📝 Syntaxe

- Type de bloc : DetectFallNegative

## 📥 Argument d'entrée

- ports d'entrée - 1 port(s) d entrée déclare(s).

## 📤 Argument de sortie

- ports de sortie - 1 port(s) de sortie déclare(s).

## 📄 Description


Sort 1 au pas ou l entrée passe de >= 0 a < 0. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Discret | 
| Type | <code>DetectFallNegative</code> | 
| Libellé | Falling Edge | 

  

<b>Description</b> 

Détecte un front descendant : sort 1 au pas ou l'entrée passe de non négative a strictement négative (<code>prev >= 0 && u < 0</code>), sinon 0. <code>InitialCondition</code> initialise la valeur précédente. Avec état ; élément par élément. 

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
| Type de bloc | DetectFallNegative | 
| Famille | Discret | 
| Taille rendue | 80 x 80 | 
| Phases | INIT, OUTPUT, UPDATE | 
| État interne ou historique | oui | 
| Type de données du signal | valeurs numériques double | 

 

<b>Algorithmes</b> 

- OUTPUT : out = (prev >= 0 && u < 0) ? 1 : 0. UPDATE : prev = u. 

<b>Équation ou règle</b> 
$$y_k = [\,u_{k-1} \ge 0 \wedge u_k < 0\,]$$
 

<b>Capacités étendues</b> 

<b>Sources d implémentation</b> 

Génération de code : prise en charge pour C et Rust. 

**Manifest:** `modules/nflow_blocks/libraries/discrete/library.json`
 

**Runtime:** `modules/nflow_blocks/src/cpp/discrete/DetectFallNegative.cpp`


## 💡 Exemple

Une rampe descendante amorcée au-dessus de 0 produit un front descendant au passage par zéro.

```matlab
d.blocks={ struct('id','r','type','Ramp','inputs',0,'outputs',1,'params',struct('slope',-1)), struct('id','ic','type','InitialCondition','inputs',1,'outputs',1,'params',struct('InitialValue',1)), struct('id','fe','type','DetectFallNegative','inputs',1,'outputs',1,'params',struct('InitialCondition',1)), struct('id','w','type','ToWorkspace','inputs',1,'outputs',0,'params',struct('VariableName','y','SaveFormat','Array')) };
d.connections={ struct('from','r','to','ic','fromIndex',0,'toIndex',0), struct('from','ic','to','fe','fromIndex',0,'toIndex',0), struct('from','fe','to','w','fromIndex',0,'toIndex',0) };
d.sampleTime=0.1; d.duration=1.0; d.solver='discrete'; d.variables=struct();
r=jsondecode(__nflow_simulate__(jsonencode(d)));
```


## 🔗 Voir aussi

[DetectRisePositive](../../nflow_blocks/discrete/DetectRisePositive.md), [DetectChange](../../nflow_blocks/discrete/DetectChange.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
