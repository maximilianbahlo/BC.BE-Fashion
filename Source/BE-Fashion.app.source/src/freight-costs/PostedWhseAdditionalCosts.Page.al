page 5407699 "Posted Whse. Additional Costs"
{
    AutoSplitKey = true;
    Caption = 'Posted Whse. Additional Costs';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    SourceTable = "Posted Whse. Additional Costs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Posted Warehouse Shipment No."; "Posted Warehouse Shipment No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Resource; Resource)
                {
                }
                field("Resource Description"; "Resource Description")
                {
                }
                field("Is Freight"; "Is Freight")
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Source Type"; "Source Type")
                {
                    Editable = false;
                }
                field("Warehouse Shipment No."; "Warehouse Shipment No.")
                {
                    Editable = false;
                }
                field("Quantity Invoiced"; "Quantity Invoiced")
                {
                }
                field("Quantity in Invoice"; "Quantity in Invoice")
                {
                }
                field("Complete in Invoice"; "Complete in Invoice")
                {
                }
            }
        }
    }

    actions
    {
    }
}

