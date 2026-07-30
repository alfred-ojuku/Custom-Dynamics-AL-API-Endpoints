namespace ServiceItemApi.ServiceItemApi;

using Microsoft.Service.Document;
using Microsoft.Service.History;

page 50146 ServiceInvoiceHeaderAPI
{
    APIGroup = 'roamcore';
    APIPublisher = 'developers';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'serviceInvoiceHeaderAPI';

    Extensible = false;
    DelayedInsert = true;


    EntityCaption = 'Service Invoice Header API';
    EntitySetCaption = 'Service Invoice Header APIs';
    EntityName = 'serviceinvoiceheader';
    EntitySetName = 'serviceinvoiceheaders';
    PageType = API;
    ODataKeyFields = SystemId;
    SourceTable = "Service Invoice Header";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(no; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(customerNo; Rec."Customer No.")
                {
                    Caption = 'Customer No.';
                }
                field(contactNo; Rec."Contact No.")
                {
                    Caption = 'Contact No.';
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(address; Rec.Address)
                {
                    Caption = 'Address';
                }
                field(city; Rec.City)
                {
                    Caption = 'City';
                }
                field(postCode; Rec."Post Code")
                {
                    Caption = 'Post Code';
                }
                field(countryRegionCode; Rec."Country/Region Code")
                {
                    Caption = 'Country/Region Code';
                }
                field(documentDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field(vatReportingDate; Rec."VAT Reporting Date")
                {
                    Caption = 'VAT Date';
                }
                field(yourReference; Rec."Your Reference")
                {
                    Caption = 'Your Reference';
                }
                field(orderDate; Rec."Order Date")
                {
                    Caption = 'Order Date';
                }
                field(billToName; Rec."Bill-to Name")
                {
                    Caption = 'Bill-to Name';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'system id';
                }
                field(billToCustomerNo; Rec."Bill-to Customer No.")
                {
                    Caption = 'Bill-to Customer No.';
                }
                field(kraInvoiceNo; Rec."Kra Invoice No")
                {
                    Caption = 'KRA Invoice No';
                }
                field(kraVerificationUrl; Rec."Kra Verification Url")
                {
                    Caption = 'KRA Verification Url';
                }
                field(cuInvoiceNumber; Rec."CU Invoice Number")
                {
                    Caption = 'CU Invoice Number';
                }
                field(cuSerialNumber; Rec."CU Serial Number")
                {
                    Caption = 'CU Serial Number';
                }
                field(message; Rec."Message")
                {
                    Caption = 'Message';
                }
                field(sentToKra; Rec."Sent to KRA")
                {
                    Caption = 'Sent to KRA';
                }
                field(customerFilter; Rec."Customer Filter")
                {
                    Caption = 'Customer Filter';
                }
                field(typeFilter; Rec."Type Filter")
                {
                    Caption = 'Type Filter';
                }
            }
            part(serviceInvoiceLines; "ServiceInvoiceLineAPI")
            {
                Caption = 'Service Invoice Lines';
                EntityName = 'serviceinvoiceline';
                EntitySetName = 'serviceinvoicelines';
                SubPageLink = "Document No." = field("No.");
            }
        }
    }
}
