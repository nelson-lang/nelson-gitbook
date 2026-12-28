# nelson.ai.marketplace.remove

Remove an installed assistant skill package.

## 📝 Syntax

- nelson.ai.marketplace.remove(name)

## 📥 Input argument

- name - a string: the name of an installed package, as listed by <b>nelson.ai.marketplace.installed</b>.

## 📄 Description


<b>nelson.ai.marketplace.remove</b> deletes an installed assistant skill package from the user skills directory. 

When no package of that name is installed, an error is raised.

## 💡 Example

Remove an installed package.

```matlab

nelson.ai.marketplace.remove('nelson-plotting')

```


## 🔗 See also

[nelson.ai.marketplace.installed](../ai/nelson.ai.marketplace.installed.md), [nelson.ai.marketplace.install](../ai/nelson.ai.marketplace.install.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
