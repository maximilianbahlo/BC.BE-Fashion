/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407594 "BET FN WS Order History Subp"
{
    Caption = 'Webshop Order History Sub';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN WS Order History Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Webshop Order No."; "Webshop Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Order No.';
                }
                field("Sales Order No."; "Sales Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Sales Order Line No."; "Sales Order Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order Line No.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field("Posted Document No."; "Posted Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document No.';
                }
                field("Posted Document Line No."; "Posted Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document Line No.';
                }
                field("Tracking No."; "Tracking No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Tracking ID.';
                }
                field("Package No."; "Package No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Package No.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Item Variant"; "Item Variant")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Line Amount"; "Line Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount.';
                }
                field("Cancel Reason"; "Cancel Reason")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Reason.';
                }
            }
        }
    }

    actions
    {
    }
}

