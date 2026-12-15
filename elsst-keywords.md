---
title: How to pass ELSST Keywords Validation (R1, elsst-keywords)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 110
---

# {{ page.title }}

This guidance explains how to pass the Metadata Uses ELSST Keywords (R1, elsst-keywords) FAIR test, which checks whether there is
a keyword element with a term from the ELSST vocabulary, and whether it is documented properly with the vocabulary name and URL.

## Why

Using internationally recognised, discipline-specific controlled vocabularies helps ensure that metadata terms have consistent
and widely understood meanings across the research community. This, in turn, improves the findability, interoperability
and reusability of data across countries, repositories and research infrastructures. To make the vocabularies and their context
clear and accessible, it is important to document each vocabulary by providing both its name and URL. This enables both people
and machines to identify and interpret the terms correctly, and supports the long-term transparency and machine-actionability
of metadata.

## What

To pass this test there needs to be:

1. At least one keyword in the metadata record
1. The keyword is documented with the correct vocabulary name: the `vocab` attribute (`//keyword/@vocab`) must be `ELSST`
1. The keyword is documented with the correct vocabulary URI: the `vocabURI` attribute (`//keyword/@vocabURI`)
   must contain the substring `elsst.cessda.eu`
1. The keyword must be a term that appears in the ELSST vocabulary

## How

The XML snippets and XPaths below apply to both DDI Codebook 2.5 and 2.6.

### XML examples for DDI Codebook 2.5 and 2.6

```xml
<keyword xml:lang="en" vocab="ELSST" vocabURI="https://elsst.cessda.eu/id">discrimination</keyword>
```

```xml
<keyword xml:lang="en" vocab="ELSST" vocabURI="https://thesauri.cessda.eu/elsst-6/en/">public services</keyword>
```

### XPaths for DDI Codebook 2.5 and 2.6

XPath of the keyword element:

```xpath
/codeBook/stdyDscr/stdyInfo/subject/keyword
```

XPath of the keyword vocab attribute:

```xpath
/codeBook/stdyDscr/stdyInfo/subject/keyword/@vocab
```

XPath of the keyword vocabURI attribute:

```xpath
/codeBook/stdyDscr/stdyInfo/subject/keyword/@vocabURI
```

## More information

More information on the use of the DDI Codebook 2.5 and 2.6 `keyword` element and its `vocab` and `vocabURI` attributes
is available in the DDI Specification:

- [DDI Codebook 2.5](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/keyword.html)
- [DDI Codebook 2.6](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/keyword.html)
