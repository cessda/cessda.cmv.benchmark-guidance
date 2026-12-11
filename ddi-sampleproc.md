---
title: How to pass DDI Sampling Procedure Vocabulary Validation (R1, ddi-sampleproc)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 160
---

# {{ page.title }}

This guidance explains how to pass the Metadata Uses DDI Sampling Procedure Vocabulary (R1, ddi-sampleproc) FAIR test,
which checks whether a term from the DDI Sampling Procedure vocabulary is used in the metadata record.

## Why

Using internationally recognised, discipline-specific controlled vocabularies helps ensure that metadata terms have consistent
and widely understood meanings across the research community. This, in turn, improves the findability, interoperability
and reusability of data across countries, repositories and research infrastructures. To make the vocabularies and their context
clear and accessible, it is important to document each vocabulary by providing both its name and URL. This enables both people
and machines to identify and interpret the terms correctly, and supports the long-term transparency and machine-actionability
of metadata.

## What

To pass this test there needs to be:

1. At least one sampling procedure element in the metadata record
1. In DDI Codebook 2.5, the text content of the sampling procedure element (`//sampProc`) must be a term that appears
   in the DDI Sampling Procedure vocabulary, or in DDI Codebook 2.6, the text content of the sampling procedure concept element
   (`//sampProc/concept`) must be a term that appears in the DDI Sampling Procedure vocabulary

It would also be good to meet the following criteria, even if they are not mandatory for passing this test:

1. The sampling procedure is documented with the correct vocabulary name: the `vocab` attribute (`//sampProc/concept/@vocab`)
   must be `DDI Sampling Procedure`
1. The sampling procedure is documented with the correct vocabulary URI: the `vocabURI` attribute (`//sampProc/concept/@vocabURI`)
   must contain the substrings `vocabularies.cessda.eu` and `SamplingProcedure`

## How

The XML snippets and XPaths below are provided separately for DDI Codebook 2.5 and 2.6.

### XML example for DDI Codebook 2.5

```xml
<sampProc xml:lang="en">Total universe/Complete enumeration
  <concept vocab="DDI Sampling Procedure"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:SamplingProcedure:2.0.2">TotalUniverseCompleteEnumeration</concept>
</sampProc>
```

### XML example for DDI Codebook 2.6

```xml
<sampProc>
  <concept xml:lang="en" vocab="DDI Sampling Procedure"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:SamplingProcedure:2.0.2"
    vocabInstanceCodeTerm="TotalUniverseCompleteEnumeration">Total universe/Complete enumeration</concept>
</sampProc>
```

### XPaths for DDI Codebook 2.5

XPath of the sampling procedure element for the term:

```xpath
/codeBook/stdyDscr/method/dataColl/sampProc
```

XPath of the sampling procedure vocab attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/sampProc/concept/@vocab
```

XPath of the sampling procedure vocabURI attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/sampProc/concept/@vocabURI
```

### XPaths for DDI Codebook 2.6

XPath of the sampling procedure concept element for the term:

```xpath
/codeBook/stdyDscr/method/dataColl/sampProc/concept
```

XPath of the sampling procedure vocab attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/sampProc/concept/@vocab
```

XPath of the sampling procedure vocabURI attribute:

```xpath
/codeBook/stdyDscr/method/dataColl/sampProc/concept/@vocabURI
```

## More information

More information on the use of the DDI Codebook 2.5 and 2.6 `sampProc` element and the `concept/@vocab` and `concept/@vocabURI`
attributes is available in the DDI Specification:

- [DDI Codebook 2.5](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/sampProc.html)
- [DDI Codebook 2.6](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/sampProc.html)
