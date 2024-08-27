/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5407740 "BET FN Advice Import Info Fltr"
{
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41

    Caption = 'Expected Whse. Receipts Filter';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field(LocationFilter_G; LocationFilterText_G)
                {
                    ToolTip = 'Specifies the Location Filter.';
                    Caption = 'Location Filter';
                    TableRelation = Location;
                }
                field(BuyFromVendorNoFilter_G; BuyFromVendorNoFilterText_G)
                {
                    ToolTip = 'Specifies the Buy From Vendor No. Filter.';
                    Caption = 'Buy-from Vendor No. Filter';
                    TableRelation = Vendor;
                }
                field(ExpectedReceiptDateFilter_G; ExpectedReceiptDateFilterText_G)
                {
                    ToolTip = 'Specifies the Expected Receipt Date Filter.';
                    Caption = 'Expected Receipt Date Filter';

                    trigger OnValidate()
                    begin
                        FilterTokens_GC.MakeDateFilter(ExpectedReceiptDateFilterText_G);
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
        BuyFromVendorNoFilterText_G: Text;
        ExpectedReceiptDateFilterText_G: Text;
        LocationFilterText_G: Text;

    /// <summary>
    /// SetFiltersInPage.
    /// </summary>
    /// <param name="LocationFilter_P">Text.</param>
    /// <param name="ExpectedReceiptDateFilter_P">Text.</param>
    /// <param name="BuyFromVendorNoFilter_P">Text.</param>
    procedure SetFiltersInPage(LocationFilter_P: Text; ExpectedReceiptDateFilter_P: Text; BuyFromVendorNoFilter_P: Text)
    begin
        LocationFilterText_G := LocationFilter_P;
        ExpectedReceiptDateFilterText_G := ExpectedReceiptDateFilter_P;
        BuyFromVendorNoFilterText_G := BuyFromVendorNoFilter_P;
    end;

    /// <summary>
    /// GetFiltersFormPage.
    /// </summary>
    /// <param name="LocationFilter_P">VAR Text.</param>
    /// <param name="ExpectedReceiptDateFilter_P">VAR Text.</param>
    /// <param name="BuyFromVendorNoFilter_P">VAR Text.</param>
    procedure GetFiltersFormPage(var LocationFilter_P: Text; var ExpectedReceiptDateFilter_P: Text; var BuyFromVendorNoFilter_P: Text)
    begin
        LocationFilter_P := LocationFilterText_G;
        ExpectedReceiptDateFilter_P := ExpectedReceiptDateFilterText_G;
        BuyFromVendorNoFilter_P := BuyFromVendorNoFilterText_G;
    end;
}

