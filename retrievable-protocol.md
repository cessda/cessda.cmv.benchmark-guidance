---
title: How to pass Retrievable Protocol Validation (A1, retrievable-protocol)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 60
---

# {{ page.title }}

This guidance explains how to pass the Retrievable Protocol Validation (A1, retrievable-protocol) FAIR test,
which checks whether the persistent identifier in the metadata can be resolved.

## Why

When a persistent identifier (PID) is resolvable it provides a reliable path to the identified data or its metadata,
even if the data are moved to a new location.
Resolvability turns the PID from a mere identifier into a functional, persistent link that supports data discovery,
access, citation, and reuse.
Without reliable resolution, the long-term value and trustworthiness of a persistent identifier are significantly reduced.

## What

To pass this test there needs to be:

1. An identifier element (`IDNo`) in the study-level metadata, with the `agency` attribute
1. An `IDNo` element that includes a PID which can be resolved, that is, an identifier of type DOI, ARK or Handle,
   as documented in the `agency` attribute
1. A URL constructed from the PID that responds when requested

## How

The XML snippets and XPaths below apply to both DDI Codebook 2.5 and 2.6.

### XML examples for DDI Codebook 2.5 and 2.6

When the PID is a DOI:

```xml
<IDNo xml:lang="en" agency="DOI">10.17026/SS/ZSQC1E</IDNo>
```

When the PID is a Handle:

```xml
<IDNo xml:lang="en" agency="Handle">hdl:21.12137/F6DTYC</IDNo>
```

### XPaths for DDI Codebook 2.5 and 2.6

XPath of the IDNo element:

```xpath
/codeBook/stdyDscr/citation/titlStmt/IDNo
```

XPath of the agency attribute:

```xpath
/codeBook/stdyDscr/citation/titlStmt/IDNo/@agency
```

## More information

More information on the use of the DDI Codebook IDNo element and agency attribute is available in the DDI Specification:

- [DDI Codebook 2.5](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/IDNo.html)
- [DDI Codebook 2.6](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/IDNo.html)
