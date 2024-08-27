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
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field(LocationFilter_G; LocationFilter_G)
                {
                    Caption = 'Location Code Filter';
                    TableRelation = Location;
                    ToolTip = 'Specifies the Location Code Filter.';
                }
                field(BuyFromVendorNoFilter_G; BuyFromVendorNoFilter_G)
                {
                    Caption = 'Buy-from Vendor No. Filter';
                    TableRelation = Vendor;
                    ToolTip = 'Specifies the Buy-from Vendor No. Filter.';
                }
                field(ExpectedReceiptDateFilter_G; ExpectedReceiptDateFilter_G)
                {
                    Caption = 'Expected Receipt Date Filter';
                    ToolTip = 'Specifies the Expected Receipt Date Filter.';

                    trigger OnValidate()
                    begin
                        FilterTokens_GC.MakeDateFilter(ExpectedReceiptDateFilter_G)
                    end;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079204; Notes)
            {
            }
            systempart(Control5079205; Links)
            {
            }
        }
    }

    actions
    {
    }

    var
        FilterTokens_GC: Codeunit "Filter Tokens";
        BuyFromVendorNoFilter_G: Text;
        ExpectedReceiptDateFilter_G: Text;
        LocationFilter_G: Text;

    /// <summary>
    /// SetFiltersInPage.
    /// </summary>
    /// <param name="LocationFilter_P">Text.</param>
    /// <param name="ExpectedReceiptDateFilter_P">Text.</param>
    /// <param name="BuyFromVendorNoFilter_P">Text.</param>
    procedure SetFiltersInPage(LocationFilter_P: Text; ExpectedReceiptDateFilter_P: Text; BuyFromVendorNoFilter_P: Text)
    begin
        LocationFilter_G := LocationFilter_P;
        ExpectedReceiptDateFilter_G := ExpectedReceiptDateFilter_P;
        BuyFromVendorNoFilter_G := BuyFromVendorNoFilter_P;
    end;

    /// <summary>
    /// GetFiltersFormPage.
    /// </summary>
    /// <param name="LocationFilter_P">VAR Text.</param>
    /// <param name="ExpectedReceiptDateFilter_P">VAR Text.</param>
    /// <param name="BuyFromVendorNoFilter_P">VAR Text.</param>
    procedure GetFiltersFormPage(var LocationFilter_P: Text; var ExpectedReceiptDateFilter_P: Text; var BuyFromVendorNoFilter_P: Text)
    begin
        LocationFilter_P := LocationFilter_G;
        ExpectedReceiptDateFilter_P := ExpectedReceiptDateFilter_G;
        BuyFromVendorNoFilter_P := BuyFromVendorNoFilter_G;
    end;
}

