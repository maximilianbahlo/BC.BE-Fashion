pageextension 5407864 "Posted Whse. Shipment List Ext" extends "Posted Whse. Shipment List"
{
    layout
    {
        addafter("Bin Code")
        {
            field("Destination No."; "Destination No.")
            {
            }
        }

        addafter("Shipment Date")
        {
            field("Total Quantity"; "Total Quantity")
            {
            }
            field("Charge forward"; "Charge forward")
            {
                Editable = false;
            }
            field("Ship. Consolidation No."; "Ship. Consolidation No.")
            {
                Editable = false;
            }
            field("Customer Name"; "Customer Name")
            {
            }
            field("Ship-to Code"; "Ship-to Code")
            {
            }
            field("Ship-to Name"; "Ship-to Name")
            {
            }
            field("Ship-to Name 2"; "Ship-to Name 2")
            {
            }
            field("Ship-to Address"; "Ship-to Address")
            {
            }
            field("Ship-to Address 2"; "Ship-to Address 2")
            {
            }
            field("Ship-to City"; "Ship-to City")
            {
            }
            field("Ship-to Contact"; "Ship-to Contact")
            {
            }
            field("Ship-to Post Code"; "Ship-to Post Code")
            {
            }
            field("Ship-to County"; "Ship-to County")
            {
            }
            field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
            {
            }
        }

        addafter("Shipment Method Code")
        {
            field("Payment Terms Code"; "Payment Terms Code")
            {
            }
            field("Payment Method Code"; "Payment Method Code")
            {
            }
            field("Currency Code"; "Currency Code")
            {
            }
            field("Pickinglist Printed"; "Pickinglist Printed")
            {
            }
            field("First Printdate Pickinglist"; "First Printdate Pickinglist")
            {
            }
            field("No. Printed"; "No. Printed")
            {
                BlankZero = true;
            }
            field("Total Amount"; "Total Amount")
            {
                BlankZero = true;
            }
            field("Total Amount (LCY)"; "Total Amount (LCY)")
            {
                BlankZero = true;
            }
            field("Allocation Document No."; "Allocation Document No.")
            {
            }
            field("Collective Delivery"; "Collective Delivery")
            {
            }
            field("2 Step Multip. Whse. Act. Doc."; "2 Step Multip. Whse. Act. Doc.")
            {
                Editable = false;
            }
            field("2 Step Multip. P. W. Act. Doc."; "2 Step Multip. P. W. Act. Doc.")
            {
                Editable = false;
            }
            field("2 Step Multip. Pick From Bin"; "2 Step Multip. Pick From Bin")
            {
                Editable = false;
            }
            field("1 Step Multip. Doc. No."; "1 Step Multip. Doc. No.")
            {
            }
        }
    }
}
