# bwtraceboundary

Trace les pixels de frontière d un objet binaire.

## 📝 Syntaxe

- B = bwtraceboundary(BW, p)
- B = bwtraceboundary(BW, p, fstep, conn)
- B = bwtraceboundary(BW, p, fstep, conn, m)

## 📥 Argument d'entrée

- BW - Image binaire d'entrée. Les valeurs non nulles sont traitées comme true.
- p - Point de départ de frontière [row column].
- fstep - Première direction de recherche.
- conn - Connectivité, 4 ou 8.
- m - Nombre maximal de points de frontière à renvoyer.

## 📤 Argument de sortie

- B - Coordonnées de frontière sous forme de matrice N-by-2 [row column].

## 📄 Description


Trace les pixels de frontière de l objet binaire qui contient le point de départ p = [ligne colonne]. Les connectivités prises en charge sont 4 et 8. La première direction de recherche peut être N, NE, E, SE, S, SW, W ou NW en connectivité 8, et N, E, S ou W en connectivité 4.

## 💡 Exemple

Tracer la frontière d un carré

```matlab
BW=false(64,64); BW(16:48,16:48)=true;
B=bwtraceboundary(BW, [16 16], 'E', 8);
figure; imagesc(BW); hold on; plot(B(:,2), B(:,1), 'r.'); title('Traced boundary');
```
<img src="bwtraceboundary_1.png" align="middle"/>


## 🔗 Voir aussi

[bwboundaries](../../../image_processing/2_image_analysis/5_regions_boundaries/bwboundaries.md), [bwperim](../../../image_processing/2_image_analysis/4_morphology/bwperim.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
