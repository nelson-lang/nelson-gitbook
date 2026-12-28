#import "../../nelson_help.typ": *

= heatmap <graphics:1_plots.4_data_distribution_plots.heatmap>

Create a heatmap chart from a numeric matrix or table.

== Syntax

- #raw("heatmap(C)");
- #raw("heatmap(xvalues, yvalues, C)");
- #raw("heatmap(tbl, xvar, yvar)");
- #raw("heatmap(tbl, xvar, yvar, 'ColorVariable', cvar)");
- #raw("heatmap(parent, ...)");
- #raw("heatmap(..., propertyName, propertyValue)");
- #raw("h = heatmap(...)");

== Input argument

/ C: Numeric matrix used as color data.
/ xvalues: Labels for matrix columns: cell string, string, character, or numeric vector.
/ yvalues: Labels for matrix rows: cell string, string, character, or numeric vector.
/ tbl: Source table used to calculate heatmap values.
/ xvar: Table variable used for x categories.
/ yvar: Table variable used for y categories.
/ cvar: Numeric table variable averaged for each x\/y category pair.
/ parent: Parent: figure, uifigure, uipanel, uitab, uibuttongroup, uigridlayout or tiledlayout. It can also be given as the #strong[Parent]; name\/value pair.
/ propertyName: Supported property name.
/ propertyValue: Property value.

== Output argument

/ h: Heatmap chart object containing the heatmap image, grid, labels, and colorbar state.

== Description

#strong[heatmap]; displays a numeric matrix as a scaled color image with row and column labels. For table input, categories are sorted and the color data is aggregated by category pair.

 The chart takes the place of the current axes of #strong[parent]; (or of the chart drawn before), with its legend and colorbar; the other children of the container are kept. Without an axes, a new one is created, in the next tile for a tiled layout. The current figure is not changed. An axes or a group is not a valid parent.

 The chart is a child of that container: it is what #strong[Children];, #strong[allchild];, #strong[findobj];, #strong[gca]; and the figure #strong[CurrentAxes]; report, and its #strong[Parent]; property is the container. Assigning #strong[Parent]; moves the chart, assigning #strong[Position];, #strong[InnerPosition];, #strong[OuterPosition]; or #strong[Units]; places it, and #strong[delete]; removes it with its colorbar. The axes that draws the chart is not listed; it is the #strong[Axes]; field of #strong[UserData];.

 On a heatmap, #strong[title];, #strong[xlabel];, #strong[ylabel];, #strong[grid];, #strong[colormap];, #strong[clim]; and #strong[colorbar]; set the matching chart property. #strong[hold];, #strong[axis];, #strong[cla];, #strong[legend];, #strong[line]; and #strong[text]; are not supported, and a heatmap cannot be added to a held axes. A new plot or #strong[subplot]; takes the place of the chart.

 With #strong[heatmap(tbl, xvar, yvar)];, color data contains counts and #strong[ColorMethod]; is #strong[count];. With #strong[ColorVariable];, color data contains means and #strong[ColorMethod]; is #strong[mean];.

 This implementation returns a #strong[heatmap]; chart object. The chart #strong[UserData]; contains the fields #strong[ChartType];, #strong[Axes];, #strong[Image];, #strong[Grid];, #strong[CellLabels];, #strong[Colorbar];, #strong[XData];, #strong[YData];, #strong[ColorData];, #strong[SourceTable];, #strong[XVariable];, #strong[YVariable];, #strong[ColorVariable];, #strong[ColorMethod];, and #strong[Options];.

 Supported name\/value properties are #strong[Title];, #strong[XLabel];, #strong[YLabel];, #strong[SourceTable];, #strong[XVariable];, #strong[YVariable];, #strong[ColorVariable];, #strong[ColorMethod];, #strong[XData];, #strong[YData];, #strong[XDisplayLabels];, #strong[YDisplayLabels];, #strong[ColorLimits];, #strong[Colormap];, #strong[ColorbarVisible];, #strong[GridVisible];, #strong[CellLabelFormat];, #strong[CellLabelColor];, #strong[MissingDataLabel];, #strong[FontColor];, #strong[FontSize];, and #strong[Visible];.


== Examples

Display a numeric heatmap.

``````matlab
C = [1 2 3; 4 5 6];
heatmap(C);
``````


#align(center)[#image("heatmap_1.svg")]
Use row and column labels.

``````matlab
C = [3 7 2; 6 5 8];
heatmap({'A', 'B', 'C'}, {'Low', 'High'}, C, ...
  'Title', 'Scores', 'XLabel', 'Column', 'YLabel', 'Group');
``````


#align(center)[#image("heatmap_2.svg")]
Create a heatmap from table categories.

``````matlab
T = table({'B'; 'A'; 'B'}, {'Y'; 'X'; 'X'}, [2; 5; 8], ...
  'VariableNames', {'x', 'y', 'v'});
heatmap(T, 'x', 'y', 'ColorVariable', 'v');
``````


#align(center)[#image("heatmap_3.svg")]
Customize colors and labels.

``````matlab
C = peaks(12);
heatmap(C, 'ColorLimits', [-6 8], 'Colormap', turbo(64), ...
  'CellLabelFormat', '%0.1f', 'GridVisible', 'off');
``````


#align(center)[#image("heatmap_4.svg")]

== See also

#nlink(<graphics:4_images.imagesc>)[imagesc];, #nlink(<graphics:3_labels_styling.4_labels_annotations.colorbar>)[colorbar];, #nlink(<graphics:3_labels_styling.2_color_styling.colormaps.colormap>)[colormap];.
