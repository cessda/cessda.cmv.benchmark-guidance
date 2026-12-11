---
title: How to pass CESSDA Topic Classification Validation (R1, topic-class)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 120
---

# {{ page.title }}

This guidance explains how to pass the Metadata Uses CESSDA Topic Classification Vocabulary (R1, topic-class) FAIR test,
which checks whether there is a topic classification element with a term from the CESSDA Topic Classification vocabulary,
and whether the vocabulary name is also documented.

## Why

Using internationally recognised, discipline-specific controlled vocabularies helps ensure that metadata terms have consistent
and widely understood meanings across the research community. This, in turn, improves the findability, interoperability
and reusability of data across countries, repositories and research infrastructures. To make the vocabularies and their context
clear and accessible, it is important to document each vocabulary by providing both its name and URL. This enables both people
and machines to identify and interpret the terms correctly, and supports the long-term transparency and machine-actionability
of metadata.

## What

To pass this test there needs to be:

1. At least one topic in the metadata record (`//topcClas`)
1. The topic is documented with the correct vocabulary name: the `vocab` attribute (`//topcClas/@vocab`)
   must be `CESSDA Topic Classification`
1. The term used must appear in the CESSDA Topic Classification vocabulary

It would also be good to meet the following criterion, even if it is not mandatory for passing this test:

1. The topic is documented with the correct vocabulary URI: the `vocabURI` attribute (`//topcClas/@vocabURI`)
   must contain the substrings `vocabularies.cessda.eu` and `TopicClassification`

## How

The XML snippets and XPaths below apply to both DDI Codebook 2.5 and 2.6.

### XML examples for DDI Codebook 2.5 and 2.6

With the vocabulary name only:

```xml
<topcClas xml:lang="en" vocab="CESSDA Topic Classification">Minorities</topcClas>
```

With the vocabulary name and URI:

```xml
<topcClas xml:lang="en" vocab="CESSDA Topic Classification"
  vocabURI="https://vocabularies.cessda.eu/v2/vocabularies/TopicClassification/4.2.3?languageVersion=en-4.2.3">
  Language and linguistics</topcClas>
```

### XPaths for DDI Codebook 2.5 and 2.6

XPath of the topic classification element:

```xpath
/codeBook/stdyDscr/stdyInfo/subject/topcClas
```

XPath of the topic classification vocab attribute:

```xpath
/codeBook/stdyDscr/stdyInfo/subject/topcClas/@vocab
```

XPath of the topic classification vocabURI attribute:

```xpath
/codeBook/stdyDscr/stdyInfo/subject/topcClas/@vocabURI
```

## More information

More information on the use of the DDI Codebook 2.5 and 2.6 `topcClas` element and its `vocab` and `vocabURI` attributes
is available in the DDI Specification:

- [DDI Codebook 2.5](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/topcClas.html)
- [DDI Codebook 2.6](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/topcClas.html)
