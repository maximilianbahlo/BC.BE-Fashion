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

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Size Run"; "BET FN Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; "BET FN Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; "BET FN Colour")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Visible = false;
                }
                field("Blocked for Purchase"; "BET FN Blocked For Purchase")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Blocked for Purchase.';
                    Visible = false;
                }
                field("Colour Description"; "BET FN Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Gross Weight"; "BET FN Gross Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Weight.';
                    Visible = false;
                }
                field("Item Id"; "Item Id")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Id.';
                    Visible = false;
                }
                field("Net Weight"; "BET FN Net Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Weight.';
                    Visible = false;
                }
                field("Sequence Size"; "BET FN Sequence Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence Size.';
                    Visible = false;
                }
                field("Statistic Colour Code"; "BET FN Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field("Tara Weight"; "BET FN Tara Weight")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tara Weight.';
                    Visible = false;
                }
                field(Inventory; "BET FN Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                    Visible = false;
                }
            }
        }
    }

    [Scope('OnPrem')]
    procedure GetSelectionFilter(): Text
    var
        ItemVariant: Record "Item Variant";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SetSelectionFilter(ItemVariant);
        exit(SelectionFilterManagement.GetSelectionFilterForItemVariant(ItemVariant));
    end;

}
