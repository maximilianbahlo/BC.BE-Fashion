page 5232670 "Quality Checks"
{
    Caption = 'Quality Checks';
    CardPageID = "Quality Check";
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Quality Check Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field("At least one piece is blocked"; "At least one piece is blocked")
                {
                    Visible = false;
                }
                field("Order No."; "Order No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Comments Exists"; "Comments Exists")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Factory No."; "Factory No.")
                {
                    Visible = false;
                }
                field("Factory Name"; "Factory Name")
                {
                    Visible = false;
                }
                field("Total Qty. Received"; "Total Qty. Received")
                {
                }
                field("Quality Check Qty."; "Quality Check Qty.")
                {
                }
                field("First Shipment Date"; "First Shipment Date")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Withdrawal exists"; "Withdrawal exists")
                {
                    Visible = false;
                }
                field("QM Location Code"; "QM Location Code")
                {
                }
                field("Target Location"; "Target Location")
                {
                }
                field("QM Released (Yes/No)"; "QM Released (Yes/No)")
                {
                }
                field("Transfer Order QM Qty. Created"; "Transfer Order QM Qty. Created")
                {
                }
                field(Finished; Finished)
                {
                }
                field("Quality Check Rating"; "Quality Check Rating")
                {
                }
                field("Quality Check Rating Descr."; "Quality Check Rating Descr.")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control5079202; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("Item No.");
            }
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

