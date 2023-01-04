/// <summary>
/// [pmde]
/// </summary>
page 5079411 "BET FN Advc Imp Info Filter"
{
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41

    Caption = 'Expected Whse. Receipts Filter';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field(LocationFilter_G; LocationFilter_G)
                {
                    ApplicationArea = All;
                    Caption = 'Location Code Filter';
                    TableRelation = Location;
                    ToolTip = 'Specifies the Location Code Filter.';
                }
                field(BuyFromVendorNoFilter_G; BuyFromVendorNoFilter_G)
                {
                    ApplicationArea = All;
                    Caption = 'Buy-from Vendor No. Filter';
                    TableRelation = Vendor;
                    ToolTip = 'Specifies the Buy-from Vendor No. Filter.';
                }
                field(ExpectedReceiptDateFilter_G; ExpectedReceiptDateFilter_G)
                {
                    ApplicationArea = All;
                    Caption = 'Expected Receipt Date Filter';
                    ToolTip = 'Specifies the Expected Receipt Date Filter.';

                    trigger OnValidate()
                    begin
                        FilterTokens_GC.MakeDateFilter(ExpectedReceiptDateFilter_G)
                    end;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079204; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079205; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    var
        FilterTokens_GC: Codeunit "Filter Tokens";
        LocationFilter_G: Text;
        ExpectedReceiptDateFilter_G: Text;
        BuyFromVendorNoFilter_G: Text;

    procedure SetFiltersInPage(LocationFilter_P: Text; ExpectedReceiptDateFilter_P: Text; BuyFromVendorNoFilter_P: Text)
    begin
        LocationFilter_G := LocationFilter_P;
        ExpectedReceiptDateFilter_G := ExpectedReceiptDateFilter_P;
        BuyFromVendorNoFilter_G := BuyFromVendorNoFilter_P;
    end;

    procedure GetFiltersFormPage(var LocationFilter_P: Text; var ExpectedReceiptDateFilter_P: Text; var BuyFromVendorNoFilter_P: Text)
    begin
        LocationFilter_P := LocationFilter_G;
        ExpectedReceiptDateFilter_P := ExpectedReceiptDateFilter_G;
        BuyFromVendorNoFilter_P := BuyFromVendorNoFilter_G;
    end;
}

