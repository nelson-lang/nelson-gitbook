# nelson.ai.marketplace.install

Install an assistant skill package.

## 📝 Syntax

- nelson.ai.marketplace.install(source)

## 📥 Input argument

- source - a string: a local <b>.nmz</b> or <b>.zip</b> file, or the name of a package in the catalog, which is then downloaded first.

## 📄 Description


<b>nelson.ai.marketplace.install</b> installs an assistant skill package into the user skills directory, under the preferences directory. 

A <b>.nmz</b> package is a zip archive that contains a <b>SKILL.md</b> file. When <b>source</b> is a catalog name, the package is downloaded with <b>nelson.ai.marketplace.search</b> before being installed; an unknown name raises an error. 

An already installed package with the same base name is replaced. After installation, the skill appears in <b>nelson.ai.skills</b> with the source <b>user</b>.

## 💡 Examples

Install a package by catalog name.

```matlab

nelson.ai.marketplace.install('nelson-plotting')

```
Install a local package file.

```matlab

nelson.ai.marketplace.install([tempdir(), '/my-skill.nmz'])

```


## 🔗 See also

[nelson.ai.marketplace.search](../ai/nelson.ai.marketplace.search.md), [nelson.ai.marketplace.installed](../ai/nelson.ai.marketplace.installed.md), [nelson.ai.marketplace.remove](../ai/nelson.ai.marketplace.remove.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
