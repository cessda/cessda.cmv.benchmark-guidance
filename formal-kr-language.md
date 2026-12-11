---
title: How to pass Formal Knowledge Representation Language Validation (I1, formal-kr-language)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 080
---

# {{ page.title }}

This guidance explains how to pass the Metadata Is Presented in a Formal Knowledge Representation Language (I1, formal-kr-language)
FAIR test, which checks whether the metadata record uses either DDI Codebook 2.5 or 2.6 and has the corresponding
namespace declaration and schema location.

## Why

When metadata is based on a discipline-appropriate metadata standard such as DDI (Data Documentation Initiative), it ensures
that research data are described consistently, comprehensively, and in ways that meet the specific needs of the social sciences.
Using DDI improves the interoperability, discoverability, interpretation, and reuse of data across repositories, organizations,
and research infrastructures.

DDI Codebook is represented in XML. Using an XML namespace within a DDI record is important because it uniquely identifies
element and attribute names, preventing naming conflicts. An XML namespace schema location is important for an XML record
because it indicates where the XML Schema (XSD) for a namespace can be found, enabling tools to validate the XML.

## What

To pass this test the metadata record must meet all of these requirements:

1. It is in DDI Codebook 2.5 or 2.6 format
1. Its root element is `codeBook`
1. The `codeBook` root element has a namespace declaration, `xmlns`, with the content `ddi:codebook:2_5` for DDI Codebook 2.5
   or `ddi:codebook:2_6` for DDI Codebook 2.6
1. The `codeBook` root element has a namespace schema location, `xsi:schemaLocation`, with the content
   `ddi:codebook:2_5 https://ddialliance.org/Specification/DDI-Codebook/2.5/XMLSchema/codebook.xsd` for DDI Codebook 2.5
   or `ddi:codebook:2_6 https://ddialliance.org/Specification/DDI-Codebook/2.6/XMLSchema/codebook.xsd` for DDI Codebook 2.6

## How

The XML snippets below are provided separately for DDI Codebook 2.5 and 2.6. The XPaths apply to both.

### XML example for DDI Codebook 2.5

```xml
<codeBook xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns="ddi:codebook:2_5" version="2.5"
xsi:schemaLocation="ddi:codebook:2_5 https://ddialliance.org/Specification/DDI-Codebook/2.5/XMLSchema/codebook.xsd" xml:lang="fi">
```

### XML example for DDI Codebook 2.6

```xml
<codeBook xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns="ddi:codebook:2_6" version="2.6"
xsi:schemaLocation="ddi:codebook:2_6 https://ddialliance.org/Specification/DDI-Codebook/2.6/XMLSchema/codebook.xsd" xml:lang="fi">
```

### XPaths for DDI Codebook 2.5 and 2.6

Put the namespace declaration, `xmlns`, on the `codeBook` root element. Although it looks like an ordinary attribute in XML,
it is handled separately as a namespace declaration. Therefore, there is no XPath such as `codeBook/@xmlns`, because `@`
selects ordinary attributes, not namespace declarations.

The `xsi:schemaLocation` attribute is defined by XML Schema. XPath of the namespace schema location:

```xpath
/codeBook/@xsi:schemaLocation
```

## More information

More information on the use of XML namespaces and the `xsi:schemaLocation` attribute is available in the W3C Recommendations:

- [Namespaces in XML 1.0 Third Edition](https://www.w3.org/TR/xml-names/)
- [XML Schema Part 1: Structures Second Edition](https://www.w3.org/TR/xmlschema-1/#xsi_schemaLocation)
