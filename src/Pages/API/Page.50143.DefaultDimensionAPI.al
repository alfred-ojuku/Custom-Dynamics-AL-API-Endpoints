namespace ServiceItemApi.ServiceItemApi;

using Microsoft.Finance.Dimension;

page 50143 "Default Dimension API"
{
    APIGroup = 'roamcore';
    APIPublisher = 'developers';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'locationAPI';
    DelayedInsert = true;
    EntityName = 'default_dimension';
    EntitySetName = 'default_dimensions';
    PageType = API;
    SourceTable = "Default Dimension";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(dimensionCode; Rec."Dimension Code")
                {
                    Caption = 'Dimension Code';
                }
                field(dimensionValueCode; Rec."Dimension Value Code")
                {
                    Caption = 'Dimension Value Code';
                }
                field(dimensionValueName; Rec."Dimension Value Name")
                {
                    Caption = 'Dimension Value Name';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
            }
        }
    }
}
