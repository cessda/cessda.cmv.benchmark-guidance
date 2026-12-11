---
title: How to pass Metadata Contains FAIR Vocabularies Validation (I2, fair-vocabulary)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 080
---

# {{ page.title }}

This guidance explains how to pass the Metadata Contains FAIR Vocabularies (I2, fair-vocabulary) FAIR test, which checks whether
any of the vocabularies used in the metadata is documented with its corresponding URL.

## Why

Including the URL of a vocabulary used in the metadata makes the meaning of the terms explicit, supports consistent
interpretation by both humans and machines, and links the metadata to authoritative definitions. This reduces ambiguity
and improves semantic interoperability across datasets, repositories and systems.

## What

To pass this test there needs to be:

1. At least one of the following study-level elements that documents the vocabulary used,
   with a working URL (web address) of the vocabulary in the `vocabURI` attribute:
   - Keyword (`//keyword/@vocabURI`)
   - Topic classification (`//topcClas/@vocabURI`)
   - Analysis unit (`//anlyUnit/concept/@vocabURI`)
   - Time method (`//timeMeth/concept/@vocabURI`)
   - Sampling procedure (`//sampProc/concept/@vocabURI`)
   - Collection mode (`//collMode/concept/@vocabURI`)

It would also be good to meet the following criterion, even if it is not mandatory for passing this test:

1. When a vocabulary is used, also document the name of the vocabulary in the `vocab` attribute:
   - Keyword (`//keyword/@vocab`)
   - Topic classification (`//topcClas/@vocab`)
   - Analysis unit (`//anlyUnit/concept/@vocab`)
   - Time method (`//timeMeth/concept/@vocab`)
   - Sampling procedure (`//sampProc/concept/@vocab`)
   - Collection mode (`//collMode/concept/@vocab`)

## How

The XML snippets below are provided separately for DDI Codebook 2.5 and 2.6. The XPaths apply to both.

### XML examples for DDI Codebook 2.5

Keyword:

```xml
<keyword vocab="ELSST" vocabURI="https://elsst.cessda.eu/id">social media</keyword>
```

Topic classification:

```xml
<topcClas vocab="CESSDA Topic Classification"
  vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.cessda.cv:TopicClassification:4.2.3">Information society</topcClas>
```

Analysis unit:

```xml
<anlyUnit>Organisation/institution
  <concept vocab="DDI Analysis Unit"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:AnalysisUnit:2.1.3">OrganizationOrInstitution</concept>
</anlyUnit>
```

Time method:

```xml
<timeMeth>Cross-section
  <concept vocab="DDI Time Method"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:TimeMethod:1.2.3">CrossSection</concept>
</timeMeth>
```

Sampling procedure:

```xml
<sampProc>Total universe/Complete enumeration
  <concept vocab="DDI Sampling Procedure"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:SamplingProcedure:2.0.2">TotalUniverseCompleteEnumeration</concept>
</sampProc>
```

Collection mode:

```xml
<collMode>Self-administered questionnaire: Web-based (CAWI)
  <concept vocab="DDI Mode of Collection"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:ModeOfCollection:5.0.1">SelfAdministeredQuestionnaire.CAWI</concept>
</collMode>
```

### XML examples for DDI Codebook 2.6

Keyword:

```xml
<keyword vocab="ELSST" vocabURI="https://elsst.cessda.eu/id">social media</keyword>
```

Topic classification:

```xml
<topcClas vocab="CESSDA Topic Classification"
  vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.cessda.cv:TopicClassification:4.2.3">Information society</topcClas>
```

Analysis unit:

```xml
<anlyUnit>
  <concept vocab="DDI Analysis Unit"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:AnalysisUnit:2.1.3"
    vocabInstanceCodeTerm="OrganizationOrInstitution">Organisation/institution</concept>
</anlyUnit>
```

Time method:

```xml
<timeMeth>
  <concept vocab="DDI Time Method"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:TimeMethod:1.2.3"
    vocabInstanceCodeTerm="CrossSection">Cross-section</concept>
</timeMeth>
```

Sampling procedure:

```xml
<sampProc>
  <concept vocab="DDI Sampling Procedure"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:SamplingProcedure:2.0.2"
    vocabInstanceCodeTerm="TotalUniverseCompleteEnumeration">Total universe/Complete enumeration</concept>
</sampProc>
```

Collection mode:

```xml
<collMode>
  <concept vocab="DDI Mode of Collection"
    vocabURI="https://vocabularies.cessda.eu/urn/urn:ddi:int.ddi.cv:ModeOfCollection:5.0.1"
    vocabInstanceCodeTerm="SelfAdministeredQuestionnaire.CAWI">Self-administered questionnaire: Web-based (CAWI)</concept>
</collMode>
```

### XPaths for DDI Codebook 2.5 and 2.6

XPaths of the keyword vocab and vocabURI attributes:

```xpath
/codeBook/stdyDscr/stdyInfo/subject/keyword/@vocab
/codeBook/stdyDscr/stdyInfo/subject/keyword/@vocabURI
```

XPaths of the topic classification vocab and vocabURI attributes:

```xpath
/codeBook/stdyDscr/stdyInfo/subject/topcClas/@vocab
/codeBook/stdyDscr/stdyInfo/subject/topcClas/@vocabURI
```

XPaths of the analysis unit vocab and vocabURI attributes:

```xpath
/codeBook/stdyDscr/stdyInfo/sumDscr/anlyUnit/concept/@vocab
/codeBook/stdyDscr/stdyInfo/sumDscr/anlyUnit/concept/@vocabURI
```

XPaths of the time method vocab and vocabURI attributes:

```xpath
/codeBook/stdyDscr/method/dataColl/timeMeth/concept/@vocab
/codeBook/stdyDscr/method/dataColl/timeMeth/concept/@vocabURI
```

XPaths of the sampling procedure vocab and vocabURI attributes:

```xpath
/codeBook/stdyDscr/method/dataColl/sampProc/concept/@vocab
/codeBook/stdyDscr/method/dataColl/sampProc/concept/@vocabURI
```

XPaths of the collection mode vocab and vocabURI attributes:

```xpath
/codeBook/stdyDscr/method/dataColl/collMode/concept/@vocab
/codeBook/stdyDscr/method/dataColl/collMode/concept/@vocabURI
```

## More information

More information on the use of these elements and their `vocab` and `vocabURI` attributes is available in the DDI Specification:

- [keyword (DDI Codebook 2.5)](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/keyword.html)
- [keyword (DDI Codebook 2.6)](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/keyword.html)
- [topcClas (DDI Codebook 2.5)](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/topcClas.html)
- [topcClas (DDI Codebook 2.6)](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/topcClas.html)
- [anlyUnit (DDI Codebook 2.5)](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/anlyUnit.html)
- [anlyUnit (DDI Codebook 2.6)](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/anlyUnit.html)
- [timeMeth (DDI Codebook 2.5)](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/timeMeth.html)
- [timeMeth (DDI Codebook 2.6)](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/timeMeth.html)
- [sampProc (DDI Codebook 2.5)](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/sampProc.html)
- [sampProc (DDI Codebook 2.6)](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/sampProc.html)
- [collMode (DDI Codebook 2.5)](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/collMode.html)
- [collMode (DDI Codebook 2.6)](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/collMode.html)
