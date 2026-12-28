# nelson.io.ZipArchive

Open ZIP archive returned by nelson.io.zip.open.

## 📝 Syntax

- z = nelson.io.zip.open(filename, mode)

## 📤 Output argument

- z - a <b>nelson.io.ZipArchive</b> handle object.

## 📄 Description


<b>nelson.io.ZipArchive</b> keeps a ZIP archive open between calls. 

Read-only properties: <b>Source</b> (file name, empty for an in-memory archive), <b>Mode</b>, <b>Compression</b> and <b>Level</b> (defaults of new entries), <b>Encryption</b> ("none", or the method used to encrypt the files written: "aes256", "aes128" or "zipcrypto") and <b>IsOpen</b>. Archives encrypted with AES-192 can still be read. 

Methods: <b>entries</b>, <b>read</b>, <b>readtext</b>, <b>write</b>, <b>add</b>, <b>tobytes</b>, <b>fopen</b> and <b>close</b>, with the same arguments as the <b>nelson.io.zip</b> functions without the first one. 

Displaying the object shows these properties. Deleting the object closes the archive.

## 💡 Example



```matlab
z = nelson.io.zip.open([], 'w', 'Compression', 'store')
z.write('a.txt', 'abc');
z.IsOpen
bytes = z.tobytes();
z.IsOpen

```


## 🔗 See also

[nelson.io.zip](../file_archiver/nelson_io_zip.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
| 2.0.0   | Encryption property added |

<!--
## 👤 Author

Allan CORNET
-->
