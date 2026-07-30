namespace ServiceItemApi.ServiceItemApi;

using Microsoft.Pricing.PriceList;

page 50144 SalesPriceListLineAPI
{
    APIGroup = 'roamcore';
    APIPublisher = 'developers';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'salesPriceListLineAPI';
    DelayedInsert = true;
    EntityName = 'salespricelistline';
    EntitySetName = 'salespricelistlines';
    PageType = API;
    SourceTable = "Price List Line";
    ODataKeyFields = SystemId;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(priceType; Rec."Price Type")
                {
                    Caption = 'Price Type';
                }
                field(productNo; Rec."Product No.")
                {
                    Caption = 'Product No.';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(unitPrice; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                }
                field(priceListCode; Rec."Price List Code")
                {
                    Caption = 'Price List Code';
                }
                field(status; Rec.Status)
                {
                    Caption = 'Price Status';
                }
                field(startingDate; Rec."Starting Date")
                {
                    Caption = 'Starting Date';
                }
            }
        }
    }
}
