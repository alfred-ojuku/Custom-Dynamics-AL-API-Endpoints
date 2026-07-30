namespace ServiceItemApi.ServiceItemApi;

using Microsoft.Inventory.Item;
using Microsoft.Pricing.PriceList;

page 50109 ItemAPI
{
    APIGroup = 'roamcore';
    APIPublisher = 'developers';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'itemAPI';
    DelayedInsert = true;
    EntityName = 'item';
    EntitySetName = 'items';
    PageType = API;
    SourceTable = Item;
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(assemblyBOM; Rec."Assembly BOM")
                {
                    Caption = 'Assembly BOM';
                }
                field(aftersalesBOM; Rec."Aftersales BOM")
                {
                    Caption = 'Aftersales BOM';
                }
                field(baseUnitOfMeasureCode; Rec."Base Unit of Measure")
                {
                    Caption = 'Base Unit of Measure';
                }
                field(blocked; Rec."Blocked")
                {
                    Caption = 'Blocked';
                }
                field(displayName; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(displayName2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                }
                field(generalProductPostingGroupCode; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                }
                field(id; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(number; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(priceIncludesTax; Rec."Price Includes VAT")
                {
                    Caption = 'Price Includes VAT';
                }
                field(inventory; Rec."Inventory")
                {
                    Caption = 'Inventory';
                }
                field(inventoryPostingGroupCode; Rec."Inventory Posting Group")
                {
                    Caption = 'Inventory Posting Group';
                }
                field(Serialized; Rec."Serialized")
                {
                    Caption = 'Serialized Items';
                }
                field(serialNoFilter; Rec."Serial No. Filter")
                {
                    Caption = 'Serial No. Filter';
                }
                field("serviceBlocked"; Rec."Service Blocked")
                {
                    Caption = 'No.';
                }
                field(type; Rec."Type")
                {
                    Caption = 'Type';
                }
                field(unitCost; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                }
                field(unitPrice; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                }
                field(sales_price; UnitPrice)
                {
                    Caption = 'Sales Price';
                }
                field(SystemId; Rec.SystemId)
                {
                    Caption = 'System Id';
                }
                field(itemCategoryCode; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                }
            }
            part(bincontents; "Item Bin Content API")
            {
                Caption = 'Bin Contents';
                EntityName = 'bincontent';
                EntitySetName = 'bincontentsv2';
                SubPageLink = "Item No." = field("No.");
            }
        }
    }
     trigger OnAfterGetRecord()
    begin
        Clear(ItemRec);
        Clear(UnitPrice);


        UnitPrice := GetUnitPriceFromPriceList(Rec."No.");

    end;

    local procedure GetUnitPriceFromPriceList(ItemNo: Code[20]): Decimal
    var
        PriceListLine: Record "Price List Line";
    begin
        if ItemNo = '' then
            exit(0);

        PriceListLine.SetRange("Price List Code", 'S00002');
        PriceListLine.SetRange("Asset No.", ItemNo);

        if PriceListLine.FindFirst() then
            exit(PriceListLine."Unit Price");

        exit(0);
    end;

    var
        ItemRec: Record Item;
        UnitPrice: Decimal;
}
