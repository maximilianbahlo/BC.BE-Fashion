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

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Code; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the Colour.';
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
                field("Blocked for Purchase"; Rec."BET FN Blocked For Purchase")
                {
                    ToolTip = 'Specifies the Blocked for Purchase.';
                    Visible = false;
                }
                field("Colour Description"; Rec."BET FN Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Gross Weight"; Rec."BET FN Gross Weight")
                {
                    ToolTip = 'Specifies the Gross Weight.';
                    Visible = false;
                }
                field("Item Id"; Rec."Item Id")
                {
                    ToolTip = 'Specifies the Item Id.';
                    Visible = false;
                }
                field("Net Weight"; Rec."BET FN Net Weight")
                {
                    ToolTip = 'Specifies the Net Weight.';
                    Visible = false;
                }
                field("Sequence Size"; Rec."BET FN Sequence Size")
                {
                    ToolTip = 'Specifies the Sequence Size.';
                    Visible = false;
                }
                field("Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field("Tara Weight"; Rec."BET FN Tara Weight")
                {
                    ToolTip = 'Specifies the Tara Weight.';
                    Visible = false;
                }
                field(Inventory; Rec."BET FN Inventory")
                {
                    ToolTip = 'Specifies the Inventory.';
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

}
