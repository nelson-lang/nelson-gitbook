#import "nelson_help.typ": *

= Géométrie

Le module Géométrie fournit des outils pour effectuer des transformations et calculs géométriques dans Nelson.

 Il prend en charge les rotations en espace tridimensionnel, les enveloppes convexes, les triangulations de Delaunay, les diagrammes de Voronoi, les recherches spatiales et l'interpolation de données dispersées.

 Ce module est utile pour l'infographie, la robotique, la géométrie algorithmique, l'interpolation et l'analyse spatiale.

== Functions

- #nlink(<geometry:alphaShape>)[alphaShape]: Objet alpha shape
- #nlink(<geometry:axes2ecc>)[axes2ecc]: Excentricité d'une ellipse à partir de ses demi-axes.
- #nlink(<geometry:boundary>)[boundary]: Facettes frontière d'un ensemble de points
- #nlink(<geometry:convhull>)[convhull]: Enveloppe convexe de points 2-D ou 3-D
- #nlink(<geometry:convhulln>)[convhulln]: Enveloppe convexe en N dimensions
- #nlink(<geometry:delaunay>)[delaunay]: Triangulation de Delaunay de points 2-D ou 3-D
- #nlink(<geometry:delaunayTriangulation>)[delaunayTriangulation]: Objet de triangulation de Delaunay
- #nlink(<geometry:delaunayn>)[delaunayn]: Triangulation de Delaunay en N dimensions
- #nlink(<geometry:dsearchn>)[dsearchn]: Recherche du point le plus proche
- #nlink(<geometry:ellipse1>)[ellipse1]: Points d'une petite ellipse sur une sphère.
- #nlink(<geometry:griddata>)[griddata]: Interpolation de données dispersées
- #nlink(<geometry:inpolygon>)[inpolygon]: Points à l'intérieur ou sur le bord d'un polygone.
- #nlink(<geometry:nsidedpoly>)[nsidedpoly]: Crée un polygone régulier.
- #nlink(<geometry:polyarea>)[polyarea]: Aire d'un polygone.
- #nlink(<geometry:polyshape>)[polyshape]: Crée un polygone.
- #nlink(<geometry:reckon>)[reckon]: Point à une distance sphérique et un azimut donnés.
- #nlink(<geometry:rectint>)[rectint]: Aire d'intersection de rectangles.
- #nlink(<geometry:rotx>)[rotx]: Matrice de transformation 3x3 pour rotation autour de l'axe x
- #nlink(<geometry:roty>)[roty]: Matrice de transformation 3x3 pour rotation autour de l'axe y
- #nlink(<geometry:rotz>)[rotz]: Matrice de transformation 3x3 pour rotation autour de l'axe z
- #nlink(<geometry:scatteredInterpolant>)[scatteredInterpolant]: Objet d'interpolation de données dispersées
- #nlink(<geometry:stlread>)[stlread]: Créer une triangulation depuis un fichier STL
- #nlink(<geometry:stlwrite>)[stlwrite]: Créer un fichier STL depuis une triangulation
- #nlink(<geometry:triangulation>)[triangulation]: Objet de triangulation
- #nlink(<geometry:tsearchn>)[tsearchn]: Localisation de point dans une triangulation
- #nlink(<geometry:voronoi>)[voronoi]: Diagramme de Voronoi de points plans
- #nlink(<geometry:voronoin>)[voronoin]: Diagramme de Voronoi en N dimensions


#nested[
#pagebreak(weak: true)
#include "alphaShape.typ"
#pagebreak(weak: true)
#include "axes2ecc.typ"
#pagebreak(weak: true)
#include "boundary.typ"
#pagebreak(weak: true)
#include "convhull.typ"
#pagebreak(weak: true)
#include "convhulln.typ"
#pagebreak(weak: true)
#include "delaunay.typ"
#pagebreak(weak: true)
#include "delaunayTriangulation.typ"
#pagebreak(weak: true)
#include "delaunayn.typ"
#pagebreak(weak: true)
#include "dsearchn.typ"
#pagebreak(weak: true)
#include "ellipse1.typ"
#pagebreak(weak: true)
#include "griddata.typ"
#pagebreak(weak: true)
#include "inpolygon.typ"
#pagebreak(weak: true)
#include "nsidedpoly.typ"
#pagebreak(weak: true)
#include "polyarea.typ"
#pagebreak(weak: true)
#include "polyshape.typ"
#pagebreak(weak: true)
#include "reckon.typ"
#pagebreak(weak: true)
#include "rectint.typ"
#pagebreak(weak: true)
#include "rotx.typ"
#pagebreak(weak: true)
#include "roty.typ"
#pagebreak(weak: true)
#include "rotz.typ"
#pagebreak(weak: true)
#include "scatteredInterpolant.typ"
#pagebreak(weak: true)
#include "stlread.typ"
#pagebreak(weak: true)
#include "stlwrite.typ"
#pagebreak(weak: true)
#include "triangulation.typ"
#pagebreak(weak: true)
#include "tsearchn.typ"
#pagebreak(weak: true)
#include "voronoi.typ"
#pagebreak(weak: true)
#include "voronoin.typ"
]
