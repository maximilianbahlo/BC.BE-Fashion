page 5079231 "Copy Item Subform Ext"
{

    // [copy-item]

    Caption = 'Copy Item Subform';
    PageType = ListPart;
    SourceTable = "Item Variant";
    SourceTableView = sorting(Sequence) order(ascending);

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Blocked for Purchase"; "Blocked for Purchase")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Gross Weight"; "Gross Weight")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Item Id"; "Item Id")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Net Weight"; "Net Weight")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Sequence Size"; "Sequence Size")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Tara Weight"; "Tara Weight")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Inventory; Inventory)
                {
                    ApplicationArea = All;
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
