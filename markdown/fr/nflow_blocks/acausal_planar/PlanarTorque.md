# PlanarTorque


<p align="center">
<img src="PlanarTorque.svg" width="72"/>
</p>
Couple externe tau applique au corps au repère a.

## 📝 Syntaxe

- Type de bloc : PlanarTorque

## 📥 Argument d'entrée

- broches physiques - 1 broche(s) physique(s) non orientée(s) ; 0 entrée(s) de signal.

## 📤 Argument de sortie

- ports de signal - 0 sortie(s) de signal (lectures de capteur).

## 📄 Description


Composant acausal (Planaire (acausal)). Couple externe tau applique au corps au repère a. 

| Champ | Valeur |
| --- | --- |
| Module | <code>nflow_blocks</code> | 
| Bibliothèque | Planaire (acausal) | 
| Type | <code>PlanarTorque</code> | 
| Libellé | PlanarTorque | 
| Solveur | Abaisse vers <code>planarMechanicalIsland</code>. Solveur de référence <code>dae</code> (algébro-différentiel) ; la boucle à pas fixe et les solveurs explicites natifs (<code>ode1</code>/<code>ode4</code>/<code>ode45</code>) sont également pris en charge (un îlot multicorps articulé nécessite <code>dae</code>). | 

  

<b>Sources d implémentation</b> 

**Manifest:** `modules/nflow_blocks/libraries/acausal_planar/library.json`
 

<details>
<summary>Catalog: <code>modules/nflow_blocks/functions/+NFlow/+internal/planarCatalog.m</code></summary>

```matlab
  c{end + 1} = pl_entry('PlanarTorque', 'Forces', {'a'}, ...
    {{'tau', 0, 'N.m'}}, '', ...
    'External torque tau applied to the body at frame a.');
```

</details>



## 🔗 Voir aussi

[PlanarWorld](../../nflow_blocks/acausal_planar/PlanarWorld.md), [PlanarFixed](../../nflow_blocks/acausal_planar/PlanarFixed.md), [PlanarBody](../../nflow_blocks/acausal_planar/PlanarBody.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | initial version |

<!--
## 👤 Auteur

Allan CORNET
-->
