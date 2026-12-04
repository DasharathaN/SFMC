# Enterprise email component library
The master email contains 14 annotated modules: masthead, edition strip, dynamic hero, editorial callout, two-column audience cards, numbered checklist, catalog-driven repeatable cards, regional feature, preference feature, terminology comparison, FAQ, security notice, next steps, legal footer.

## AMPscript architecture
AttributeValue, Empty, RaiseError, Concat, LookupOrderedRows, RowCount, Row, Field, FOR/NEXT and conditional branches. Create Education_Content_Catalog before preview: AudienceRole Text(20), DisplayOrder Number, Active Text(1), Title Text(150), Description Text(500); composite key AudienceRole + DisplayOrder. Import content-catalog.csv. Catalog content must be approved plain text; do not insert untrusted HTML. A zero-row result falls back to generic content; missing DE is a configuration error. Subject variable is intended for SFMC subject configuration, not automatically set by HTML title. Configure subject as %%=v(@subject)=%% only after verifying evaluation order in SFMC.

## Rendering and testing
Fluid 640px table, Outlook conditional wrapper, mobile stack, hidden preheader, inline CSS, live text, semantic headings and presentation tables. Validate actual Outlook/Gmail/iOS rendering, screen reader order, dark mode, link resolution and AMPscript runtime. Existing demo.html remains a simplified logic simulator, not a pixel-identical preview. No platform test or production deployment claimed.
