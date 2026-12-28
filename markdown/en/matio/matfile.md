# matfile

Load and save parts of variables in a MAT-file.

## 📝 Syntax

- m = matfile(filename)
- m = matfile(filename, 'Writable', isWritable)
- value = m.name
- value = m.name(i1, ..., iN)
- m.name = value
- m.name(i1, ..., iN) = value
- sz = size(m, name)
- [d1, ..., dN] = size(m, name)
- d = size(m, name, dim)
- names = who(m, pattern1, ..., patternN)
- info = whos(m, pattern1, ..., patternN)

## 📥 Input argument

- filename - character vector or string scalar: MAT-file name. Without extension, <code>.mat</code> is appended. A relative name is searched in the current folder, then on the search path.
- isWritable - logical scalar: enables or disables saving through the object. Default is <code>false</code> for an existing file and <code>true</code> for a new file.
- i1, ..., iN - one subscript per dimension: a positive integer, an increasing range with a constant step such as <code>10:2:50</code>, or <code>:</code>.
- pattern1, ..., patternN - variable names, with the <code>*</code> wildcard, or <code>'-regexp'</code> followed by regular expressions.

## 📤 Output argument

- m - <b>nelson.io.MatFile</b> handle object connected to the file.

## 📄 Description


<b>matfile</b> creates an object connected to a MAT-file. No data is read when the object is created. Variables of the file are accessed with the dot syntax, as fields of a structure. 

<b>m.name</b> loads the whole variable. <b>m.name(i1, ..., iN)</b> loads only the selected block. On Version 7.3 MAT-files, numeric and logical variables are read directly from the file, so a block of a large variable is read without loading the variable. Other classes, and files of older versions, load the whole variable before indexing it; older versions also emit the warning <b>Nelson:matfile:wholeVariableLoad</b>. 

<b>m.name = value</b> adds or replaces a variable. <b>m.name(i1, ..., iN) = value</b> changes a block. On Version 7.3 MAT-files, a block inside a numeric, char or logical variable is written in place. A block outside the current size grows the variable, filled with zeros. A new variable is created with the class of the assigned value. <b>m.name(i1, ..., iN) = []</b> deletes the selected elements. 

When the file does not exist, it is created as a Version 7.3 MAT-file on the first assignment. 

The object has one property, <b>Properties</b>, with two fields: 

- <b>Properties.Source:</b> full path of the MAT-file (read-only). 
- <b>Properties.Writable:</b> logical scalar, whether assignments are allowed. 

Rules for subscripts: 

- Give a subscript for every dimension: linear indexing is not supported. 
- Only <code>()</code> indexing is supported, with numeric subscripts. Ranges must increase with a constant step. 
- Using <code>end</code> in a subscript loads the whole variable. Use <b>size(m, name)</b> to get the size without loading data. 
- The assigned value must have the class of the variable, or another floating-point class for a floating-point variable, or another integer class for an integer variable. A complex value cannot be assigned into a real variable. 
- A block of a sparse variable can be read but not assigned. 
- String arrays, function handles and objects can be loaded or saved as a whole only. 

<b>size</b>, <b>who</b> and <b>whos</b> inspect the file without loading the variables. Call them with function syntax, for example <code>size(m, 'x')</code>.

## 📚 Bibliography

Thanks to MATIO library (http://sourceforge.net/projects/matio/).

## 💡 Examples

Save blocks of a variable, then load a part of it.

```matlab
filename = [tempname(), '.mat'];
m = matfile(filename)
m.savedVar(81:100, 81:100) = magic(20);
[nrows, ncols] = size(m, 'savedVar')
loadVar = m.savedVar(nrows - 19:nrows, 86:95)
```
Mean of each column without loading the whole variable.

```matlab
filename = [tempname(), '.mat'];
stocks = rand(1000, 4);
savemat(filename, 'stocks', '-v7.3');
m = matfile(filename);
[nrows, ncols] = size(m, 'stocks');
avgs = zeros(1, ncols);
for k = 1:ncols
  avgs(k) = mean(m.stocks(:, k));
end
avgs
```
Enable write access to an existing file.

```matlab
filename = [tempname(), '.mat'];
x = magic(4);
savemat(filename, 'x', '-v7.3');
m = matfile(filename);
m.Properties.Writable = true;
m.x(2, :) = [0 0 0 0];
m.y = 'new variable';
whos(m)
```


## 🔗 See also

[loadmat](../matio/loadmat.md), [savemat](../matio/savemat.md), [whosmat](../matio/whosmat.md), [whomat](../matio/whomat.md), [nh5file](../hdf5/nh5file.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |

<!--
## 👤 Author

Allan CORNET
-->
