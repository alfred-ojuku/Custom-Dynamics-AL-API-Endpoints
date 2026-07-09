# Custom Dynamics AL API Endpoints

This repository contains custom Dynamics 365 Business Central AL objects used to expose business-specific API endpoints and related extensions.

## Project structure

```text
.
├── app.json
├── README.md
├── .vscode/
└── src/
    ├── Codeunits/
    ├── PageExtensions/
    ├── Pages/
    │   └── API/
    └── TableExtensions/
```

## Conventions

- Keep `app.json` at the repository root.
- Store all AL source files under `src/`.
- Group files by AL object type first, then by purpose.
- Use predictable filenames: `ObjectType.ObjectId.ObjectName.al`.
- Keep API pages in `src/Pages/API/`.
- Keep UI page extensions in `src/PageExtensions/`.
- Keep table extensions in `src/TableExtensions/`.
- Keep business logic codeunits in `src/Codeunits/`.

## Current scope

- `src/Pages/API/` contains custom API pages.
- `src/PageExtensions/` contains page extensions such as the Item Card additions.
- `src/TableExtensions/` contains table extensions backing the custom fields exposed by the pages.
- `src/Codeunits/` contains supporting posting or processing logic.
