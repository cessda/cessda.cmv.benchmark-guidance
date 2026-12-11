---
title: How to pass DDI Mode of Collection Vocabulary Validation (R1, ddi-collection-mode)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 130
---

# {{ page.title }}

This guidance explains how to pass the Metadata Uses DDI Mode of Collection Vocabulary (R1, ddi-collection-mode) FAIR test,
which checks whether a term from the DDI Mode of Collection vocabulary is used in the metadata record.

## Why

Using internationally recognised, discipline-specific controlled vocabularies helps ensure that metadata terms have consistent
and widely understood meanings across the research community. This, in turn, improves the findability, interoperability
and reusability of data across countries, repositories and research infrastructures. To make the vocabularies and their context
clear and accessible, it is important to document each vocabulary by providing both its name and URL. This enables both people
and machines to identify and interpret the terms correctly, and supports the long-term transparency and machine-actionability
of metadata.

## What

To pass this test there needs to be:

1. At least one mode of collection element in the metadata record
1. In DDI Codebook 2.5, the text content of the mode of collection element (`//collMode`) must be a term that appears
   in the DDI Mode of Collection vocabulary, or in DDI Codebook 2.6, the text content of the mode of collection concept element
   (`//collMode/concept`) must be a term that appears in the DDI Mode of Collection vocabulary

It would also be good to meet the following criteria, even if they are not mandatory for passing this test:

1. The mode of collection is documented with the correct vocabulary name: the `vocab` attribute (`//collMode/concept/@vocab`)
   must be `DDI Mode of Collection`
1. The mode of collection is documented with the correct vocabulary URI: the `vocabURI` attribute (`//collMode/concept/@vocabURI`)
   must contain the substrings `vocabularies.cessda.eu` and `ModeOfCollection`

## How

The XML snippets and XPaths below are provided separately for DDI Codebook 2.5 and 2.6.

### XML example for DDI Codebook 2.5

```xml
<collMode xml:lang="de">Selbstverfasste Schriften und/oder Tagebücher: Webbasiert
  <concept vocab="DDI Mode of Collection"
    vocabURI="https://vocabularies.cessda.eu/v2/vocabularies/ModeOfCollection/5.0.1?languageVersion=de-5.0.1">SelfAdministeredWritingsAndDiaries.WebBased</concept>
</collMode>
```

### XML example for DDI Codebook 2.6

```xml
<collMode>
  <concept xml:lang="de" vocab="DDI Mode of Collection"
    vocabURI="https://vocabularies.cessda.eu/v2/vocabularies/ModeOfCollection/5.0.1?languageVersion=de-5.0.1"
    vocabInstanceCodeTerm="SelfAdministeredWritingsAndDiaries.WebBased">Selbstverfasste Schriften und/oder Tagebücher: Webbasiert</concept>
</collMode>
```

### XPaths for DDI Codebook 2.5

XPath of the mode of collection element for the term:

```xpath
/codeBook/stdyDscr/method/dataColl/collMode
```

XPath of the mode of collection vocab attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/collMode/concept/@vocab
```

XPath of the mode of collection vocabURI attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/collMode/concept/@vocabURI
```

### XPaths for DDI Codebook 2.6

XPath of the mode of collection concept element for the term:

```xpath
/codeBook/stdyDscr/method/dataColl/collMode/concept
```

XPath of the mode of collection vocab attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/collMode/concept/@vocab
```

XPath of the mode of collection vocabURI attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/collMode/concept/@vocabURI
```

## More information

More information on the use of the DDI Codebook 2.5 and 2.6 `collMode` element and the `concept/@vocab` and `concept/@vocabURI`
attributes is available in the DDI Specification:

- [DDI Codebook 2.5](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/collMode.html)
- [DDI Codebook 2.6](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/collMode.html)
