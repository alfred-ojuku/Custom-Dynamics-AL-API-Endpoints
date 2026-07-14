# RoamCoreAPI

`RoamCoreAPI` is a Microsoft Dynamics 365 Business Central AL extension that exposes custom API pages for Roam business workflows. The project extends standard Business Central entities and publishes additional endpoints for inventory, transfers, pricing, service operations, journals, and related master data.

This app is useful when standard Business Central APIs do not expose the fields, filters, or posting flows needed by external systems such as mobile apps, middleware, ecommerce integrations, warehouse tools, or internal operational platforms.

## Project goals

- Expose business-specific Business Central data through custom AL API pages.
- Support operational scenarios that rely on items, bins, transfers, reservations, service orders, and journals.
- Extend standard tables and UI pages where custom fields are needed for API consumers or internal users.
- Keep the extension small, focused, and easy to evolve as integration requirements change.

## Solution summary

The extension currently targets:

- `platform`: `25.0.0.0`
- `application`: `25.0.0.0`
- `runtime`: `14.0`
- object range: `50100` to `50149`
- feature flags: `NoImplicitWith`

The app metadata lives in [app.json](/Users/alfred/Documents/AL/ServiceItemApi/app.json:1). At the time of writing, the extension name is `RoamCoreAPI` and the package version is `1.0.0.22`.

## What the project contains

This repository is mainly made up of custom `PageType = API` objects, with a few supporting extensions and a codeunit:

- API pages for inventory and warehouse data
- API pages for sales and pricing data
- API pages for service management data
- API pages for transfer and posted transfer data
- API pages for journals, dimensions, and numbering support
- table extensions that add custom fields used by the solution
- a page extension that surfaces custom item fields on the Item Card
- a codeunit for transfer-related processing logic

## API publishing pattern

Most API pages in this project follow the custom Business Central API model with:

- `APIPublisher = 'Alfred'`
- `APIGroup = 'roamcore'`
- `APIVersion = 'v1.0'`

In Business Central, that generally means endpoints are exposed through the custom API route pattern:

```text
/api/{publisher}/{group}/{version}/companies({companyId})/{entitySetName}
```

Example shape:

```text
/api/alfred/roamcore/v1.0/companies({companyId})/items
```

The exact route depends on the `APIPublisher`, `APIGroup`, `APIVersion`, and `EntitySetName` defined in each API page.

## Functional coverage

The current API surface covers the following areas.

### Inventory and warehouse

- Bin API
- Bin Content API
- Item Bin Content API
- Item API
- Item Ledger Entries API
- Item Journal API
- Reservation Entry API
- Tracking Specification API
- Default Dimension API

### Sales and pricing

- Sales Orders API
- Sales Line API
- Price List Line API
- Sales Price List Line API
- Customer custom API

### Service operations

- Service Item API
- Service Header API
- Service Order Line API
- Service Line API
- Service Ledger Entries API

### Transfer operations

- Transfers Header API
- Transfer Order Lines API
- Posted Transfer Header API
- Posted Transfer Line API
- transfer posting helper codeunit

### Finance and setup support

- Cash Receipt Journal API
- Number Series Lines API
- Entry Summary API

## AL object inventory

### API pages

The main source files are stored in [src/Pages/API](/Users/alfred/Documents/AL/ServiceItemApi/src/Pages/API).

- `50101` Bin Content API
- `50102` Item Journal API
- `50103` Sales Orders API
- `50104` Entry Summary
- `50105` Reservation Entry API
- `50106` Item Ledger Entries API
- `50107` Sales Line API
- `50108` Price List Line API
- `50109` Item API
- `50110` Service Ledger Entries API
- `50111` Bin API
- `50112` Posted Transfer Header
- `50123` Service Item API
- `50129` Service Line
- `50130` Transfers Header API
- `50131` Transfer Order Lines
- `50133` Customer custom API
- `50134` Cash Receipt Journal API
- `50136` Service Header API
- `50137` Service Order Line API
- `50140` Tracking Specification
- `50141` Posted Transfer Line
- `50142` Number Series Lines
- `50143` Default Dimension API
- `50144` Sales Price List Line API
- `50145` Item Bin Content API

### Extensions

- [src/TableExtensions/TableExt.50110.ItemExtAftersalesBOM.al](/Users/alfred/Documents/AL/ServiceItemApi/src/TableExtensions/TableExt.50110.ItemExtAftersalesBOM.al:1)
  adds custom item fields used by the solution, including `Aftersales BOM` and `Serialized`.
- [src/TableExtensions/TableExt.50111.BinContentTableExt.al](/Users/alfred/Documents/AL/ServiceItemApi/src/TableExtensions/TableExt.50111.BinContentTableExt.al:1)
  extends `Bin Content`.
- [src/PageExtensions/PageExt.50111.ItemCardExtAftersalesBOM.al](/Users/alfred/Documents/AL/ServiceItemApi/src/PageExtensions/PageExt.50111.ItemCardExtAftersalesBOM.al:1)
  adds the custom item fields to the `Item Card` page.

### Codeunits

- [src/Codeunits/Codeunit.50132.TransferOrderAPI.al](/Users/alfred/Documents/AL/ServiceItemApi/src/Codeunits/Codeunit.50132.TransferOrderAPI.al:1)
  contains transfer-order-related business logic.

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

## Structure conventions

- Keep `app.json` at the repository root.
- Store all AL source files under `src/`.
- Group files by AL object type first, then by purpose.
- Use filenames in the form `ObjectType.ObjectId.ObjectName.al`.
- Keep custom API pages in `src/Pages/API/`.
- Keep page extensions in `src/PageExtensions/`.
- Keep table extensions in `src/TableExtensions/`.
- Keep reusable logic in `src/Codeunits/`.

## Development setup

The workspace includes a VS Code AL launch configuration in [.vscode/launch.json](/Users/alfred/Documents/AL/ServiceItemApi/.vscode/launch.json:1) for a Microsoft cloud sandbox environment.

Current launch profile:

- configuration name: `Microsoft cloud sandbox`
- environment type: `Sandbox`
- schema update mode: `ForceSync`
- startup object: page `22`

To work on the project locally, the usual flow is:

1. Open the repository in VS Code with the AL Language extension installed.
2. Download symbols for the target Business Central environment.
3. Build or package the extension.
4. Publish to the configured sandbox.
5. Validate the custom API endpoints from Business Central, Postman, or your integration client.

## Repository purpose

This repository is best thought of as an integration layer for Roam-specific Business Central processes. Its value is not only in exposing records, but in exposing the right records, with the right shape, and with the right business behavior for downstream systems.
