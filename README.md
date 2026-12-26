# abap-templates

> **Moved.** `zabapdoc_cl_adoc_templates` is part of [abap-textblocks](https://github.com/abap-documents/abap-textblocks) from its 0.4, with the same name and interface. New installations use that repository. This repository stays for its existing tags. If this package is installed, remove it before pulling abap-textblocks 0.4, so that the class belongs to one package only.

Versioned document template management, data binding and template resolution for ABAP.

Call `zabapdoc_cl_adoc_templates=>resolve` with an authorized, tenant-local catalog.
Filter by ID, format, approval and inclusive dates. Prefer the requested language over English, then company over global, then highest version. Languages match in any case. Keep keys unique. An initial result signals no match. Supply inherited text by binding a child into the parent's {{BODY}} slot. Use `bind` for plain text and check error before use. Values are inserted literally once. Apply escaping in your output format. Storage and tenant separation belong to the caller.

Install the tagged source with abapGit in its own package. Use the paired -702 tag on older systems. Run `npm ci` and `npm test` on Node 22. Checks use synthetic data and transpiled ABAP. Target system activation remains unverified.
