---
title: How to pass CESSDA Provenance Information Validation (R1, provenance)
parent: CESSDA FAIR Benchmark Guidance
has_children: false
is_hidden: false
nav_order: 100
---

# {{ page.title }}

This guidance explains how to pass the Metadata Contains CESSDA Provenance Information (R1, provenance) FAIR test, which checks
whether at least one provenance-related element (publisher, creator or funding) is present in the metadata record.

## Why

Provenance information about the publisher, creator or funder is important for understanding the origin and context of a dataset
and for clarifying responsibility for its creation and stewardship. Providing this information enables users to assess the data's
trustworthiness, authenticity and suitability for reuse with greater confidence. Clear provenance also supports appropriate
attribution and helps make relationships between data, organisations, researchers and funding activities transparent and traceable.

## What

To pass this test there needs to be:

1. At least one instance of one of the following elements in the metadata record:
   - Publisher information (`//distrbtr`)
   - Creator information (`//AuthEnty`)
   - Funding information (`//grantNo`)

## How

The XML snippets and XPaths below apply to both DDI Codebook 2.5 and 2.6.

### XML examples for DDI Codebook 2.5 and 2.6

Publisher:

```xml
<distrbtr abbr="FSD" URI="https://www.fsd.tuni.fi/">Finnish Social Science Data Archive</distrbtr>
```

Creator:

```xml
<AuthEnty affiliation="Tampere University. Finnish Social Science Data Archive">Moilanen, Katja</AuthEnty>
```

Funding:

```xml
<grantNo agency="Academy of Finland">367592</grantNo>
```

### XPaths for DDI Codebook 2.5 and 2.6

XPath of the distrbtr (publisher) element:

```xpath
/codeBook/stdyDscr/citation/distStmt/distrbtr
```

XPath of the AuthEnty (creator) element:

```xpath
/codeBook/stdyDscr/citation/rspStmt/AuthEnty
```

XPath of the grantNo (funding) element:

```xpath
/codeBook/stdyDscr/citation/prodStmt/grantNo
```

## More information

More information on the use of the DDI Codebook 2.5 and 2.6 `distrbtr`, `AuthEnty` and `grantNo` elements is available
in the DDI Specification:

- [distrbtr (DDI Codebook 2.5)](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/distrbtr.html)
- [distrbtr (DDI Codebook 2.6)](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/distrbtr.html)
- [AuthEnty (DDI Codebook 2.5)](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/AuthEnty.html)
- [AuthEnty (DDI Codebook 2.6)](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/AuthEnty.html)
- [grantNo (DDI Codebook 2.5)](https://docs.ddialliance.org/DDI-Codebook/2.5/xmlschema/schemas/codebook_xsd/elements/grantNo.html)
- [grantNo (DDI Codebook 2.6)](https://docs.ddialliance.org/DDI-Codebook/2.6/xmlschema/schemas/codebook_xsd/elements/grantNo.html)
