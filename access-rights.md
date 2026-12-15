---
title: How to pass Access Rights Validation (A1, access-rights)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 070
---

# {{ page.title }}

This guidance explains how to pass the Access Rights Validation (A1, access-rights) FAIR test, which checks whether
the COAR Access Rights Vocabulary is used to indicate whether the data is openly available or access is restricted.

## Why

Using the COAR Access Rights Vocabulary in metadata provides a consistent way to indicate whether data is openly available
or access is restricted. This helps users understand the access conditions before attempting to obtain the data.
It also enables services that harvest and process metadata to interpret access rights consistently
and support more accurate discovery and filtering.

## What

To pass this test there needs to be:

1. In DDI Codebook 2.5, at least one `conditions` element, or in DDI Codebook 2.6, at least one `typeOfAccess`
   (`dataAccs/typeOfAccess`) element
1. The `conditions` or `typeOfAccess` element must include "open" or "restricted" as a substring,
   for example "open access" or "restricted access"

It would also be good to meet the following criterion, even if it is not mandatory for passing this test:

1. Document the use of the COAR Access Rights Vocabulary, using the `elementVersion` attribute in DDI Codebook 2.5
   and the `vocab` attribute in DDI Codebook 2.6.
   Please note that using the `elementVersion` attribute for the vocabulary name is not consistent with the intended use
   of this attribute as defined in the specification.

## How

The XML snippets and XPaths below are provided separately for DDI Codebook 2.5 and 2.6.

### XML example for DDI Codebook 2.5

```xml
<conditions elementVersion="COAR Access Rights Vocabulary">open access</conditions>
```

### XML example for DDI Codebook 2.6

```xml
<typeOfAccess vocab="COAR Access Rights Vocabulary">restricted access</typeOfAccess>
```

### XPaths for DDI Codebook 2.5

XPath of the conditions element:

```xpath
/codeBook/stdyDscr/dataAccs/useStmt/conditions
```

XPath of the elementVersion attribute:

```xpath
/codeBook/stdyDscr/dataAccs/useStmt/conditions/@elementVersion
```

### XPaths for DDI Codebook 2.6

XPath of the typeOfAccess element:

```xpath
/codeBook/stdyDscr/dataAccs/typeOfAccess
```

XPath of the vocab attribute:

```xpath
/codeBook/stdyDscr/dataAccs/typeOfAccess/@vocab
```

## More information

More information on the use of the DDI Codebook 2.5 `conditions` and 2.6 `typeOfAccess` elements and their attributes
is available in the DDI Specification:

- [DDI Codebook 2.5](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/conditions.html)
- [DDI Codebook 2.6](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/typeOfAccess.html)
