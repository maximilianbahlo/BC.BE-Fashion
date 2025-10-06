/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
page 5079231 "BET FN Copy Item Subpage Ext"
{

    // [copy-item]

    Caption = 'Copy Item Subform';
    PageType = ListPart;
    SourceTable = "Item Variant";
    SourceTableView = sorting("BET FN Sequence") order(ascending);
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Item Variant" = r;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                }
                field(Size; Rec."BET FN Size")
                {
                }
                field(Colour; Rec."BET FN Colour")
                {
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Blocked for Purchase"; Rec."Purchasing Blocked")
                {
                    ToolTip = 'Specifies whether the item is blocked for purchase.';
                    Visible = BETFNBlockedForPurchasingVisible;
                }
                field("Purchasing Blocked"; Rec."Purchasing Blocked")
                {
                    ToolTip = 'Specifies whether the item is blocked for purchase.';
                    Visible = not this.BETFNBlockedForPurchasingVisible;
                }
                field("Colour Description"; Rec."BET FN Colour Description")
                {
                    Visible = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Gross Weight"; Rec."BET FN Gross Weight")
                {
                    Visible = false;
                }
                field("Item Id"; Rec."Item Id")
                {
                    ToolTip = 'Specifies the Item Id.';
                    Visible = false;
                }
                field("Net Weight"; Rec."BET FN Net Weight")
                {
                    Visible = false;
                }
                field("Sequence Size"; Rec."BET FN Sequence Size")
                {
                    Visible = false;
                }
                field("Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
                {
                    Visible = false;
                }
                field("Tara Weight"; Rec."BET FN Tara Weight")
                {
                    Visible = false;
                }
                field(Inventory; Rec."BET FN Inventory")
                {
                    Visible = false;
                }
            }
        }
    }

    /// <summary>
    /// GetSelectionFilter.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetSelectionFilter(): Text
    var
        ItemVariant: Record "Item Variant";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SetSelectionFilter(ItemVariant);
        exit(SelectionFilterManagement.GetSelectionFilterForItemVariant(ItemVariant));
    end;

    var
        BETFNBlockedForPurchasingVisible: Boolean;

    trigger OnOpenPage()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        this.BETFNBlockedForPurchasingVisible := not BETFNFeatureKeyMgt.IsPurchasingBlockedEnabled();
    end;

}
