pageextension 5407825 "Posted Whse. Receipt List Ext" extends "Posted Whse. Receipt List"
{
    layout
    {
        addafter("Location Code")
        {
            field(Canceled; Canceled)
            {
            }
        }

        addlast(Control1)
        {
            field("Destination Type"; "Destination Type")
            {
            }
            field("Destination No."; "Destination No.")
            {
            }
            field("Destination Name"; "Destination Name")
            {
            }
            field("Vendor Shipment No."; "Vendor Shipment No.")
            {
            }
            field("Vendor Invoice No."; "Vendor Invoice No.")
            {
            }
            field("Currency Code"; "Currency Code")
            {
            }
            field("Total Quantity"; "Total Quantity")
            {
                DecimalPlaces = 0 : 2;
            }
            field("Total Amount"; "Total Amount")
            {
                BlankZero = true;
            }
            field("Total Amount (LCY)"; "Total Amount (LCY)")
            {
                BlankZero = true;
            }
            field("Transport Method"; "Transport Method")
            {
            }
            field("Transport Reference"; "Transport Reference")
            {
            }
            field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
            {
            }
            field("Port of Departure"; "Port of Departure")
            {
            }
            field("Port of Arrival"; "Port of Arrival")
            {
            }
            field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
            {
            }
            field("Bill of Lading No."; "Bill of Lading No.")
            {
            }
            field("Container Type"; "Container Type")
            {
            }
            field("Container No."; "Container No.")
            {
            }
            field("Customs Registration No."; "Customs Registration No.")
            {
            }
            field("No. of Boxes"; "No. of Boxes")
            {
            }
            field("Type of shipment"; "Type of shipment")
            {
            }
            field("Unit Volume"; "Unit Volume")
            {
            }
            field(Weight; Weight)
            {
            }
        }
    }

    actions
    {
        modify(List)
        {
            ShortcutKey = 'Shift+Ctrl+L';
        }

        addlast("&Receipt")
        {
            action("Qualitätskontrollen")
            {
                Caption = 'Qualitätskontrollen';
                Image = Documents;
                RunObject = Page "Quality Checks";
                RunPageLink = "Posted Whse. Receipt No." = FIELD("No.");
            }
        }
    }
}
