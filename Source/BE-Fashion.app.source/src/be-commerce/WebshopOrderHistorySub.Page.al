page 5407594 "Webshop Order History Sub"
{
    Caption = 'Webshop Order History Sub';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Webshop Order History Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Editable = false;
                field("Entry No."; "Entry No.")
                {
                }
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Webshop Order No."; "Webshop Order No.")
                {
                }
                field("Sales Order No."; "Sales Order No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Sales Order Line No."; "Sales Order Line No.")
                {
                }
                field(Type; Type)
                {
                }
                field("Posted Document No."; "Posted Document No.")
                {
                }
                field("Posted Document Line No."; "Posted Document Line No.")
                {
                }
                field("Tracking No."; "Tracking No.")
                {
                }
                field("Package No."; "Package No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field(Colour; Colour)
                {
                }
                field("Item Variant"; "Item Variant")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Line Amount"; "Line Amount")
                {
                }
                field("Cancel Reason"; "Cancel Reason")
                {
                }
            }
        }
    }

    actions
    {
    }
}

