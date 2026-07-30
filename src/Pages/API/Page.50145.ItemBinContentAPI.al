namespace ServiceItemApi.ServiceItemApi;

using Microsoft.Warehouse.Structure;

page 50145 "Item Bin Content API"
{
    APIGroup = 'roamcore';
    APIPublisher = 'developers';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'itemBinContentAPI';
    DelayedInsert = true;
    EntityName = 'bincontent';
    EntitySetName = 'bincontentsv2';
    PageType = API;
    SourceTable = "Bin Content";
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                field(binCode; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                }
                field(systemID; Rec.SystemId)
                {
                    Caption = 'System ID';
                }
                field("blockMovement"; Rec."Block Movement")
                {
                    Caption = 'Block Movement';
                }
            }
        }
    }
}
