namespace ServiceItemApi.ServiceItemApi;

using Microsoft.FixedAssets.FixedAsset;

page 50148 FixedAssetHeaderAPI
{
    APIGroup = 'roamcore';
    APIPublisher = 'developers';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'fixedAssetHeaderAPI';
    DelayedInsert = true;
    EntityName = 'fixedassetsheader';
    EntitySetName = 'fixedassetsheaders';
    PageType = API;
    SourceTable = "Fixed Asset";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(acquired; Rec.Acquired)
                {
                    Caption = 'Acquired';
                }
                field(blocked; Rec.Blocked)
                {
                    Caption = 'Blocked';
                }
                field(budgetedAsset; Rec."Budgeted Asset")
                {
                    Caption = 'Budgeted Asset';
                }
                field(comment; Rec.Comment)
                {
                    Caption = 'Comment';
                }
                field(componentOfMainAsset; Rec."Component of Main Asset")
                {
                    Caption = 'Component of Main Asset';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(description2; Rec."Description 2")
                {
                    Caption = 'Description 2';
                }
                field(faClassCode; Rec."FA Class Code")
                {
                    Caption = 'FA Class Code';
                }
                field(faLocationCode; Rec."FA Location Code")
                {
                    Caption = 'FA Location Code';
                }
                field(faLocationId; Rec."FA Location Id")
                {
                    Caption = 'FA Location Id';
                }
                field(faPostingGroup; Rec."FA Posting Group")
                {
                    Caption = 'FA Posting Group';
                }
                field(faSubclassCode; Rec."FA Subclass Code")
                {
                    Caption = 'FA Subclass Code';
                }
                field(globalDimension1Code; Rec."Global Dimension 1 Code")
                {
                    Caption = 'Global Dimension 1 Code';
                }
                field(globalDimension2Code; Rec."Global Dimension 2 Code")
                {
                    Caption = 'Global Dimension 2 Code';
                }
                field(image; Rec.Image)
                {
                    Caption = 'Image';
                }
                field(inactive; Rec.Inactive)
                {
                    Caption = 'Inactive';
                }
                field(insured; Rec.Insured)
                {
                    Caption = 'Insured';
                }
                field(lastDateModified; Rec."Last Date Modified")
                {
                    Caption = 'Last Date Modified';
                }
                field(locationCode; Rec."Location Code")
                {
                    Caption = 'Location Code';
                }
                field(mainAssetComponent; Rec."Main Asset/Component")
                {
                    Caption = 'Main Asset/Component';
                }
                field(maintenanceVendorNo; Rec."Maintenance Vendor No.")
                {
                    Caption = 'Maintenance Vendor No.';
                }
                field(nextServiceDate; Rec."Next Service Date")
                {
                    Caption = 'Next Service Date';
                }
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(noSeries; Rec."No. Series")
                {
                    Caption = 'No. Series';
                }
                field(responsibleEmployee; Rec."Responsible Employee")
                {
                    Caption = 'Responsible Employee';
                }
                field(responsibleEmployeeId; Rec."Responsible Employee Id")
                {
                    Caption = 'Responsible Employee Id';
                }
                field(searchDescription; Rec."Search Description")
                {
                    Caption = 'Search Description';
                }
                field(serialNo; Rec."Serial No.")
                {
                    Caption = 'Serial No.';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(vendorNo; Rec."Vendor No.")
                {
                    Caption = 'Vendor No.';
                }
                field(warrantyDate; Rec."Warranty Date")
                {
                    Caption = 'Warranty Date';
                }
                field(isRentalBattery; Rec."Is Rental Battery")
                {
                    Caption = 'Is Rental Battery';
                }
            }
        }
    }
}
