---
title: How to pass DDI Analysis Unit Vocabulary Validation (R1, ddi-analysis-unit)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 140
---

# {{ page.title }}

This guidance explains how to pass the Metadata Uses DDI Analysis Unit Vocabulary (R1, ddi-analysis-unit) FAIR test,
which checks whether a term from the DDI Analysis Unit vocabulary is used in the metadata record.

## Why

Using internationally recognised, discipline-specific controlled vocabularies helps ensure that metadata terms have consistent
and widely understood meanings across the research community. This, in turn, improves the findability, interoperability
and reusability of data across countries, repositories and research infrastructures. To make the vocabularies and their context
clear and accessible, it is important to document each vocabulary by providing both its name and URL. This enables both people
and machines to identify and interpret the terms correctly, and supports the long-term transparency and machine-actionability
of metadata.

## What

To pass this test there needs to be:

1. At least one analysis unit element in the metadata record
1. In DDI Codebook 2.5, the text content of the analysis unit element (`//anlyUnit`) must be a term that appears
   in the DDI Analysis Unit vocabulary, or in DDI Codebook 2.6, the text content of the analysis unit concept element
   (`//anlyUnit/concept`) must be a term that appears in the DDI Analysis Unit vocabulary

It would also be good to meet the following criteria, even if they are not mandatory for passing this test:

1. The analysis unit is documented with the correct vocabulary name: the `vocab` attribute (`//anlyUnit/concept/@vocab`)
   must be `DDI Analysis Unit`
1. The analysis unit is documented with the correct vocabulary URI: the `vocabURI` attribute (`//anlyUnit/concept/@vocabURI`)
   must contain the substrings `vocabularies.cessda.eu` and `AnalysisUnit`

## How

The XML snippets and XPaths below are provided separately for DDI Codebook 2.5 and 2.6.

### XML example for DDI Codebook 2.5

```xml
<anlyUnit xml:lang="sv">Organisation/institution
  <concept vocab="DDI Analysis Unit"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:AnalysisUnit:2.1.3">OrganizationOrInstitution</concept>
</anlyUnit>
```

### XML example for DDI Codebook 2.6

```xml
<anlyUnit>
  <concept xml:lang="sv" vocab="DDI Analysis Unit"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:AnalysisUnit:2.1.3"
    vocabInstanceCodeTerm="OrganizationOrInstitution">Organisation/institution</concept>
</anlyUnit>
```

### XPaths for DDI Codebook 2.5

XPath of the analysis unit element for the term:

```xpath
/codeBook/stdyDscr/stdyInfo/sumDscr/anlyUnit
```

XPath of the analysis unit vocab attribute:

```xpath
/codeBook/stdyDscr/stdyInfo/sumDscr/anlyUnit/concept/@vocab
```

XPath of the analysis unit vocabURI attribute:

```xpath
/codeBook/stdyDscr/stdyInfo/sumDscr/anlyUnit/concept/@vocabURI
```

### XPaths for DDI Codebook 2.6

XPath of the analysis unit concept element for the term:

```xpath
/codeBook/stdyDscr/stdyInfo/sumDscr/anlyUnit/concept
```

XPath of the analysis unit vocab attribute:

```xpath
/codeBook/stdyDscr/stdyInfo/sumDscr/anlyUnit/concept/@vocab
```

XPath of the analysis unit vocabURI attribute:

```xpath
/codeBook/stdyDscr/stdyInfo/sumDscr/anlyUnit/concept/@vocabURI
```

## More information

More information on the use of the DDI Codebook 2.5 and 2.6 `anlyUnit` element and the `concept/@vocab` and `concept/@vocabURI`
attributes is available in the DDI Specification:

- [DDI Codebook 2.5](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/anlyUnit.html)
- [DDI Codebook 2.6](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/anlyUnit.html)
