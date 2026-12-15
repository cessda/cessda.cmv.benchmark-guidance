---
title: How to pass DDI Time Method Vocabulary Validation (R1, ddi-time-method)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 150
---

# {{ page.title }}

This guidance explains how to pass the Metadata Uses DDI Time Method Vocabulary (R1, ddi-time-method) FAIR test,
which checks whether a term from the DDI Time Method vocabulary is used in the metadata record.

## Why

Using internationally recognised, discipline-specific controlled vocabularies helps ensure that metadata terms have consistent
and widely understood meanings across the research community. This, in turn, improves the findability, interoperability
and reusability of data across countries, repositories and research infrastructures. To make the vocabularies and their context
clear and accessible, it is important to document each vocabulary by providing both its name and URL. This enables both people
and machines to identify and interpret the terms correctly, and supports the long-term transparency and machine-actionability
of metadata.

## What

To pass this test there needs to be:

1. At least one time method element in the metadata record
1. In DDI Codebook 2.5, the text content of the time method element (`//timeMeth`) must be a term that appears
   in the DDI Time Method vocabulary, or in DDI Codebook 2.6, the text content of the time method concept element
   (`//timeMeth/concept`) must be a term that appears in the DDI Time Method vocabulary

It would also be good to meet the following criteria, even if they are not mandatory for passing this test:

1. The time method is documented with the correct vocabulary name: the `vocab` attribute (`//timeMeth/concept/@vocab`)
   must be `DDI Time Method`
1. The time method is documented with the correct vocabulary URI: the `vocabURI` attribute (`//timeMeth/concept/@vocabURI`)
   must contain the substrings `vocabularies.cessda.eu` and `TimeMethod`

## How

The XML snippets and XPaths below are provided separately for DDI Codebook 2.5 and 2.6.

### XML example for DDI Codebook 2.5

```xml
<timeMeth xml:lang="it">Longitudinale: Basata su coorte/evento
  <concept vocab="DDI Time Method"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:TimeMethod:1.2.3">Longitudinal.CohortEventBased</concept>
</timeMeth>
```

### XML example for DDI Codebook 2.6

```xml
<timeMeth>
  <concept xml:lang="it" vocab="DDI Time Method"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:TimeMethod:1.2.3"
    vocabInstanceCodeTerm="Longitudinal.CohortEventBased">Longitudinale: Basata su coorte/evento</concept>
</timeMeth>
```

### XPaths for DDI Codebook 2.5

XPath of the time method element for the term:

```xpath
/codeBook/stdyDscr/method/dataColl/timeMeth
```

XPath of the time method vocab attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/timeMeth/concept/@vocab
```

XPath of the time method vocabURI attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/timeMeth/concept/@vocabURI
```

### XPaths for DDI Codebook 2.6

XPath of the time method concept element for the term:

```xpath
/codeBook/stdyDscr/method/dataColl/timeMeth/concept
```

XPath of the time method vocab attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/timeMeth/concept/@vocab
```

XPath of the time method vocabURI attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/timeMeth/concept/@vocabURI
```

## More information

More information on the use of the DDI Codebook 2.5 and 2.6 `timeMeth` element and the `concept/@vocab` and `concept/@vocabURI`
attributes is available in the DDI Specification:

- [DDI Codebook 2.5](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/timeMeth.html)
- [DDI Codebook 2.6](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/timeMeth.html)
