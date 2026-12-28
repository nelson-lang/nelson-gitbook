# nelson.ai.marketplace.search

Search the assistant skill marketplace catalog.

## 📝 Syntax

- result = nelson.ai.marketplace.search()
- result = nelson.ai.marketplace.search(query)

## 📥 Input argument

- query - a string: filter text matched against each entry name and description. When omitted or empty, the whole catalog is returned.

## 📤 Output argument

- result - a struct array, one entry per package, with the fields <b>name</b>, <b>description</b> and <b>url</b>.

## 📄 Description


<b>nelson.ai.marketplace.search</b> queries the online skill catalog and returns the matching packages. 

When the catalog cannot be reached, an empty result is returned rather than raising an error. 

Pass a returned package <b>name</b> to <b>nelson.ai.marketplace.install</b> to install it.

## 💡 Examples

List the whole catalog.

```matlab

result = nelson.ai.marketplace.search()

```
Search for a topic.

```matlab

result = nelson.ai.marketplace.search('plot')

```


## 🔗 See also

[nelson.ai.marketplace.install](../ai/nelson.ai.marketplace.install.md), [nelson.ai.marketplace.installed](../ai/nelson.ai.marketplace.installed.md), [nelson.ai.skills](../ai/nelson.ai.skills.md).

## 🕔 History

| Version | 📄 Description     |
| ------- | --------------- |
| 2.0.0   | initial version |
