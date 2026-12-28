# rendererinfo

Informations sur le moteur de rendu graphique.

## 📝 Syntaxe

- info = rendererinfo()
- info = rendererinfo(target)

## 📥 Argument d'entrée

- target - Objets graphiques : axes, graphiques ou figures. Un tableau de n objets retourne un tableau de structures 1 par n.

## 📤 Argument de sortie

- info - Une structure : informations sur le moteur de rendu.

## 📄 Description


<b>info = rendererinfo()</b> retourne le moteur de rendu qui dessine les figures de la session courante. 

<b>info = rendererinfo(target)</b> retourne le moteur de rendu qui dessine chaque objet cible. 

Les fenêtres de figures du bureau sont dessinées avec OpenGL. Dans le bureau web et dans la version WebAssembly, les figures sont dessinées par la page du navigateur, avec WebGL, ou avec un canvas 2D quand WebGL n'est pas disponible. 

La structure <b>info</b> contient ces champs : 

| Champ | Description | 
| --- | --- | 
| GraphicsRenderer | **'OpenGL'** ou **'OpenGL Software'** (fenêtres de figures, sur la carte graphique ou sur un rendu logiciel), **'WebGL'** ou **'WebGL Software'** (page du navigateur), **'Canvas'** (page du navigateur sans WebGL), **'None'** (aucun moteur de rendu : pas de contexte OpenGL 2.0 utilisable, ou aucune page de navigateur n'a encore signalé son moteur). | 
| Vendor | Fabricant de l'implémentation du moteur de rendu. | 
| Version | Version de l'implémentation du moteur de rendu. | 
| RendererDevice | Périphérique qui exécute le moteur de rendu : le modèle de carte graphique avec l'accélération matérielle. | 
| Details | Structure de détails supplémentaires. Vide pour les moteurs 'Canvas' et 'None'. | 

 

La structure <b>Details</b> contient ces champs : 

| Champ | Description | 
| --- | --- | 
| HardwareSupportLevel | **'Full'** (matériel graphique, OpenGL 3.0 ou WebGL 2 et plus), **'Basic'** (matériel graphique, version plus ancienne), **'None'** (rendu logiciel). | 
| SupportsDepthPeelTransparency | Prise en charge de la transparence par depth peeling (logique). | 
| SupportsAlignVertexCenters | Prise en charge de l'alignement des centres de sommets (logique). | 
| SupportsGraphicsSmoothing | Prise en charge du lissage graphique (multi-échantillonnage) (logique). | 
| MaxTextureSize | Taille maximale de texture, en pixels. | 
| MaxFrameBufferSize | Taille maximale du frame buffer, en pixels. | 



## 💡 Exemples

Moteur de rendu de la session

```matlab
info = rendererinfo()
info.Details
```
Moteur de rendu de plusieurs axes

```matlab
f = figure();
ax1 = subplot(1, 2, 1);
ax2 = subplot(1, 2, 2);
info = rendererinfo([ax1, ax2]);
info(2).GraphicsRenderer
```


## 🔗 Voir aussi

[figure](../../../graphics/2_graphics_objects/1_object_management/figure.md), [axes](../../../graphics/2_graphics_objects/1_object_management/axes.md), [getframe](../../../graphics/4_images/getframe.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
