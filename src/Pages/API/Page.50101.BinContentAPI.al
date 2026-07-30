page 50101 "Bin Content API"
{
    APIGroup = 'roamcore';
    APIPublisher = 'developers';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'binContentAPI';

    Extensible = false;
    DelayedInsert = true;

    EntityCaption = 'Bin Content API';
    EntitySetCaption = 'Bin Content APIs';
    EntityName = 'bincontents';
    EntitySetName = 'bincontents';
    PageType = API;
    ODataKeyFields = SystemId;
    SourceTable = "Bin Content";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(atoComponentsPickQtyBase; Rec."ATO Components Pick Qty (Base)")
                {
                    Caption = 'ATO Components Pick Qty (Base)';
                }
                field(atoComponentsPickQty; Rec."ATO Components Pick Qty.")
                {
                    Caption = 'ATO Components Pick Qty.';
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                        trigger OnValidate()
                        begin
                            Rec.Validate("Bin Code");
                        end;
                }
                field(binRanking; Rec."Bin Ranking")
                {
                    Caption = 'Bin Ranking';
                }
                field(binTypeCode; Rec."Bin Type Code")
                {
                    Caption = 'Bin Type Code';
                }
                field(blockMovement; Rec."Block Movement")
                {
                    Caption = 'Block Movement';
                }
                field(crossDockBin; Rec."Cross-Dock Bin")
                {
                    Caption = 'Cross-Dock Bin';
                }
                field(dedicated; Rec.Dedicated)
                {
                    Caption = 'Dedicated';
                }
                field(default; Rec.Default)
                {
                    Caption = 'Default';
                }
                field("fixed"; Rec."Fixed")
                {
                    Caption = 'Fixed';
                }
                field(itemNo; Rec."Item No.")
                {
                    Caption = 'Item No.';
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                }
                field(maxQty; Rec."Max. Qty.")
                {
                    Caption = 'Max. Qty.';
                }
                field(minQty; Rec."Min. Qty.")
                {
                    Caption = 'Min. Qty.';
                }
                field(negAdjmtQty; Rec."Neg. Adjmt. Qty.")
                {
                    Caption = 'Neg. Adjmt. Qty.';
                }
                field(negativeAdjmtQtyBase; Rec."Negative Adjmt. Qty. (Base)")
                {
                    Caption = 'Negative Adjmt. Qty. (Base)';
                }
                field(pickQty; Rec."Pick Qty.")
                {
                    Caption = 'Pick Qty.';
                }
                field(pickQuantityBase; Rec."Pick Quantity (Base)")
                {
                    Caption = 'Pick Quantity (Base)';
                }
                field(posAdjmtQty; Rec."Pos. Adjmt. Qty.")
                {
                    Caption = 'Pos. Adjmt. Qty.';
                }
                field(positiveAdjmtQtyBase; Rec."Positive Adjmt. Qty. (Base)")
                {
                    Caption = 'Positive Adjmt. Qty. (Base)';
                }
                field(putAwayQty; Rec."Put-away Qty.")
                {
                    Caption = 'Put-away Qty.';
                }
                field(putAwayQuantityBase; Rec."Put-away Quantity (Base)")
                {
                    Caption = 'Put-away Quantity (Base)';
                }
                field(qtyPerUnitOfMeasure; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                field(quantityBase; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(baseUnitCode; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                }
                field(zoneCode; Rec."Zone Code")
                {
                    Caption = 'Zone Code';
                }
                field(itemDescription; ItemDescription)
                {
                    Caption = 'Item Description';
                    Editable = false;
                }
                field(itemType; ItemType)
                {
                    Caption = 'Item Type';
                    Editable = false;
                }
                field(itemCategoryCode; ItemCategoryCode)
                {
                    Caption = 'Item Category Code';
                    Editable = false;
                }
                field(itemBlocked; ItemBlocked)
                {
                    Caption = 'Item Blocked';
                    Editable = false;
                }
                field(aftersalesBOM; Rec."Aftersales BOM")
                {
                    Caption = 'Aftersales BOM';
                    Editable = false;
                }
                field(itemInventory; ItemInventory)
                {
                    Caption = 'Item Inventory';
                    Editable = false;
                }
                field(unitPrice; UnitPrice)
                {
                    Caption = 'Unit Price';
                    Editable = false;
                }
                field(unitCost; UnitCost)
                {
                    Caption = 'Unit Cost';
                    Editable = false;
                }
                field(postingGroupCode; PostingGroupCode)
                {
                    Caption = 'Inventory Posting Group';
                    Editable = false;
                }
                field(serviceBlocked; ServiceBlocked)
                {
                    Caption = 'Service Blocked';
                    Editable = false;
                }
                field(serialized; Serialized)
                {
                    Caption = 'Serialized';
                    Editable = false;
                }
            }
        }
    }
 trigger OnAfterGetRecord()
    begin
        Clear(ItemRec);

        Clear(ItemDescription);
        Clear(ItemType);
        Clear(ItemCategoryCode);
        Clear(ItemBlocked);
        Clear(ItemInventory);
        Clear(UnitPrice);
        Clear(UnitCost);
        Clear(BaseUnitCode);
        Clear(PostingGroupCode);
        Clear(ServiceBlocked);
        Clear(Serialized);

        UnitPrice := GetUnitPriceFromPriceList(Rec."Item No.");

        if ItemRec.Get(Rec."Item No.") then begin
            ItemDescription := ItemRec.Description;
            ItemType := Format(ItemRec.Type);
            ItemCategoryCode := ItemRec."Item Category Code";
            ItemBlocked := ItemRec.Blocked;
            ItemInventory := ItemRec.Inventory;
            UnitCost := ItemRec."Unit Cost";
            BaseUnitCode := ItemRec."Base Unit of Measure";
            PostingGroupCode := ItemRec."Inventory Posting Group";
            ServiceBlocked := ItemRec."Service Blocked";
            Serialized := ItemRec."Serialized";
        end;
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
        ItemDescription: Text[100];
        ItemType: Text[30];
        ItemCategoryCode: Code[20];
        ItemBlocked: Boolean;
        ItemInventory: Decimal;
        UnitPrice: Decimal;
        UnitCost: Decimal;
        BaseUnitCode: Code[10];
        PostingGroupCode: Code[20];
        ServiceBlocked: Boolean;
        Serialized: Boolean;
}
