# nelson.ai.marketplace.installed

List the installed assistant skill packages.

## 📝 Syntax

- result = nelson.ai.marketplace.installed()

## 📤 Output argument

- result - a struct array, one entry per installed package, with the fields <b>name</b> and <b>path</b>.

## 📄 Description


<b>nelson.ai.marketplace.installed</b> lists the assistant skill packages installed in the user skills directory, under the preferences directory. 

Each entry gives the package <b>name</b> and the <b>path</b> of its installed folder. Use <b>nelson.ai.marketplace.remove</b> to uninstall one by name.

## 💡 Example

List the installed packages.

```matlab

result = nelson.ai.marketplace.installed()

```


## 🔗 See also

[nelson.ai.marketplace.install](../ai/nelson.ai.marketplace.install.md), [nelson.ai.marketplace.remove](../ai/nelson.ai.marketplace.remove.md), [nelson.ai.marketplace.search](../ai/nelson.ai.marketplace.search.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
