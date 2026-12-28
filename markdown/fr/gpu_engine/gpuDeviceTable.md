# gpuDeviceTable

Décrit les périphériques GPU dans une table.

## 📝 Syntaxe

- t = gpuDeviceTable()

## 📤 Argument de sortie

- t - une table avec une ligne par périphérique : Index, Name, Vendor, Backend, MaxBufferSize, DeviceAvailable et DeviceSelected.

## 📄 Description


<b>gpuDeviceTable()</b> liste le périphérique GPU utilisé. Nelson pilote un seul périphérique à la fois : la table a une ligne.

## 💡 Exemple



```matlab
if canUseGPU()
  t = gpuDeviceTable()
end
```


## 🔗 Voir aussi

[gpuDevice](../gpu_engine/gpuDevice.md), [gpuDeviceCount](../gpu_engine/gpuDeviceCount.md).

## 🕔 Historique

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | version initiale |

<!--
## 👤 Auteur

Allan CORNET
-->
