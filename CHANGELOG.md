# Changes

## Unreleased

- Fix `bind`: blanks before a placeholder and at the end of the text are kept. `Dear {{NAME}}` could become `DearAda`.
- Fix `resolve`: a language matches in any case, for the requested language and for the fallback EN, as in abap-textblocks.
- Raise abaplint to 2.120.154 and activate nearly all of its rules.
- Describe both methods and the errors of `bind` in ABAP Doc.
- Test precedence, validity dates, unmatched templates and both errors of `bind`.

## 0.1.0

Scoped template selection and binding. Call `zabapdoc_cl_adoc_templates=>resolve` with an authorized, tenant-local catalog.
