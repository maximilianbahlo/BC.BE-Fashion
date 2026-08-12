namespace BeTerna.Fashion.Inventory.Lot.Document;

using BeTerna.Fashion.Inventory.Lot;
using System.Text;

page 5407823 "Default Lot List"
{
    AccessByPermission = tabledata "Default Lot Header" = R;
    ApplicationArea = All;
    Caption = 'Default Lots';
    CardPageId = "Default Lot Card";
    Editable = false;
    PageType = List;
    SourceTable = "Default Lot Header";
    UsageCategory = Administration;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source Code"; Rec."Source Code")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field(Division; Rec.Division)
                {
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = ItemCategoryCodeVisible;
                }
                field(Brand; Rec.Brand)
                {
                }
                field(Season; Rec.Season)
                {
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                }
                field(Sizes; DefaultLotHelper.GetSizeRangeForDefaultLotCode(Rec."No."))
                {
                    Caption = 'Sizes';
                    ToolTip = 'Specifies the size of the lot.';
                }
                field(Blocked; Rec.Blocked)
                {
                }
            }
        }


        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        ItemCategoryCodeVisible := BETFNFashionCheckMgt.GetItemCategoryFieldVisibility(Page::"Default Lot List");
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"Default Lot List");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"Default Lot List");
    end;

    /// <summary>
    /// Returns the selection filter in text format.
    /// </summary>
    /// <returns></returns>
    procedure GetSelectionFilter(): Text
    var
        DefaultLotHeader: Record "Default Lot Header";
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(DefaultLotHeader);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(DefaultLotHeader, DefaultLotHeader.FieldNo("No.")));
    end;

    /// <summary>
    /// Sets the selection filter to the provided record.
    /// </summary>
    /// <param name="DefaultLotHeader">The record to set the selection filter for.</param>
    procedure SetSelection(var DefaultLotHeader: Record "Default Lot Header")
    begin
        CurrPage.SetSelectionFilter(DefaultLotHeader);
    end;

    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
        DefaultLotHelper: Codeunit "Default Lot Helper";
        DivisionVisible: Boolean;
        ItemCategoryCodeVisible: Boolean;
        MainWaregroupVisible: Boolean;
}