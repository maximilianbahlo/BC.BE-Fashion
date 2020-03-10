pageextension 5407712 "Item Ledger Entries Ext" extends "Item Ledger Entries"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
            field("Order Season"; "Order Season")
            {
            }
            field(Brand; Brand)
            {
            }
            field("Main Waregroup"; "Main Waregroup")
            {
            }
            field("Item Category Code"; "Item Category Code")
            {
            }
        }
        addafter("Cost Amount (Non-Invtbl.)(ACY)")
        {
            field("Sales Stock Value"; "Sales Stock Value")
            {
            }
        }
        addafter("Drop Shipment")
        {
            field("Is IC Sale"; "Is IC Sale")
            {
                ToolTip = 'Specifies whether the items on the line have been shipped directly to the customer.';
                Visible = false;
            }
            field("Is Innercompany Posting"; "Is Innercompany Posting")
            {
                ToolTip = 'Specifies whether the items on the line have been shipped directly to the customer.';
                Visible = false;
            }
        }
    }

    actions
    {
        addafter("&Value Entries")
        {
            action("&Sales Value Entries")
            {
                Caption = '&Sales Value Entries';
                Image = ValueLedger;
                RunObject = Page "Stock Value Entries";
                RunPageLink = "Item Ledger Entry No." = FIELD("Entry No.");
                RunPageView = SORTING("Item Ledger Entry No.", Adjustment, "Posting Date");
                ShortCutKey = 'Ctrl+F6';
            }
        }
        addlast("&Application")
        {
            action(CostTracing)
            {
                Caption = 'Cost &Tracing';
                Image = Trace;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    ItemCostTracing: Page "Item Cost Tracing";
                begin
                    ItemCostTracing.Initialize(Rec);
                    ItemCostTracing.RunModal();
                end;
            }
        }
    }
}
