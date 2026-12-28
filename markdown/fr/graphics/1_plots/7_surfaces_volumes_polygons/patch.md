# patch

Créer des patchs de polygones colorés

## 📝 Syntaxe

- patch(X, Y, C)
- patch(X, Y, Z, C)
- patch('XData', X, 'YData', Y)
- patch('XData', X, 'YData', Y, 'ZData', Z)
- patch('Faces', F, 'Vertices', V)
- patch(S)
- patch(..., propertyName, propertyValue)
- patch(ax, ...)
- go = patch(...)

## 📥 Argument d'entrée

- X - Coordonnées x : vecteur ou matrice.
- Y - Coordonnées y : vecteur ou matrice.
- Z - Coordonnées z : vecteur ou matrice.
- C - Tableau de couleurs : scalaire, vecteur, tableau m-par-n-par-3 de triplets RGB.
- ax - Valeur scalaire d'objet graphique : conteneur parent, spécifié comme axes.
- propertyName - Chaîne de caractères scalaire ou vecteur ligne.
- propertyValue - Une valeur.
- S - Structure avec des champs correspondant aux propriétés du patch et leurs valeurs.

## 📤 Argument de sortie

- go - Objet graphique : type patch.

## 📄 Description


<b>patch(X, Y, C)</b> crée une forme polygonale 2D avec des sommets définis par les coordonnées <b>X</b> et <b>Y</b>, et remplit la forme avec la couleur <b>C</b>. 

<b>patch(X, Y, Z, C)</b> crée une forme polygonale 3D avec des sommets définis par les coordonnées <b>X</b>, <b>Y</b> et <b>Z</b>, et remplit la forme avec la couleur <b>C</b>. 

<b>patch(..., PropertyName, PropertyValue, ...)</b> définit des propriétés optionnelles pour l'objet patch à l'aide de paires nom-valeur. 

<b>patch('Faces', F, 'Vertices', V)</b> crée un ou plusieurs polygones. 

<b>go = patch(...)</b> retourne le handle <b>go</b> de l'objet patch créé. 

Une face peut être concave. Quand son contour se croise lui-même, un point est rempli si une demi-droite issue de ce point coupe le contour un nombre impair de fois (règle pair-impair) : le centre d'une étoile à cinq branches tracée d'un seul trait reste vide. Des sommets NaN découpent une face en contours séparés. 

Voir [proprietes de patch](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.patch.properties.md) pour la liste complète des propriétés.

## 💡 Exemples



```matlab
fig = figure('Color', 'k');
ax = gca();
ax.Color = 'k';
f=0.1;
t=0:f^2:2*pi;
r=pi/4;
p=r*t+r;
patch([cos(p), 0], [sin(p), 0], 'y');
c = eye(3);
for a=2:2:6
  patch([t/4+a, a+r*(1+cos(t/2)),a], [-f*cos(3*(a+t))-r,r*sin(t/2),-1], c(a/2,:));
  patch(a +f*cos(t)'+r./[1,0.65], f*(2+sin(t)').*[1,1], 'k', 'EdgeColor', 'w', 'LineWidth', pi)
end
axis equal
axis off
```
<img src="patch_1.svg" align="middle"/>


```matlab
f =figure('Color', 'w');
x = [-1 1 0 -1];
y = [-1/sqrt(3) -1/sqrt(3) 2*sqrt(3)/3 -1/sqrt(3)];
plot(x,y,'k','LineWidth',3);
t = 0:0.001:2*pi;
xc = cos(t)/3+x';
yc = sin(t)/3-y';
for i = 1:3
    patch(xc(i,:),yc(i,:),'k');
end
patch(x,-y,'w','EdgeColor','w');
axis('equal')
axis('off')
```
<img src="patch_2.svg" align="middle"/>
Masque 3D de Nefertiti

```matlab
nefertiti_directory = [modulepath('graphics', 'root'), '/examples/nefertiti-mask/'];
load([nefertiti_directory, 'nefertiti-mask.nh5']);
figure('Color', [1, 1, 1]);
patch('Faces', Faces, 'Vertices', Vertices, 'FaceVertexCData', Colors, ...
      'EdgeColor', 'white', ...
      'FaceColor', 'interp', 'FaceAlpha', 1);
axis equal
axis off
view([0, 0, 1]);
```
<img src="patch_3.svg" align="middle"/>
Canal alpha

```matlab
x = [1 3 4 3 1 0];
y = [0 0 2 4 4 2];
z = [0 0 0 0 0 0];
figure();
hold on
patch(x,y,z,'cyan','FaceAlpha',0.3)
patch(x+2,y,z,'magenta','FaceAlpha',0.3)
patch(x+1,y+2,z,'yellow','FaceAlpha',0.3)
```
<img src="patch_4.svg" align="middle"/>


## 🔗 Voir aussi

[proprietes de patch](../../../graphics/2_graphics_objects/4_properties/nelson.graphics.patch.properties.md), [surf](../../../graphics/1_plots/7_surfaces_volumes_polygons/surf.md), [fill](../../../graphics/1_plots/7_surfaces_volumes_polygons/fill.md), [fill3](../../../graphics/1_plots/7_surfaces_volumes_polygons/fill3.md), [colormap](../../../graphics/3_labels_styling/2_color_styling/colormaps/colormap.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 1.0.0   | version initiale |
| 1.7.0   | Ajout des callbacks CreateFcn, DeleteFcn. |
| --   | Ajout de la propriété BeingDeleted. |

<!--
## 👤 Auteur

Allan CORNET
-->
