/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407825 "BET FN Posted Whse Rcpt Lt Ext" extends "Posted Whse. Receipt List"
{
    layout
    {
        addafter("Location Code")
        {
            field(Canceled; "BET FN Canceled")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the record is canceled.';
            }
        }

        addlast(Control1)
        {
            field("Destination Type"; "BET FN Destination Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Type.';
            }
            field("Destination No."; "BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
            field("Destination Name"; "BET FN Destination Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Name.';
            }
            field("Vendor Shipment No."; "Vendor Shipment No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Shipment No.';
            }
            field("Vendor Invoice No."; "BET FN Vendor Invoice No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Invoice No.';
            }
            field("Currency Code"; "BET FN Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Total Quantity"; "BET FN Total Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity.';
                DecimalPlaces = 0 : 2;
            }
            field("Total Amount"; "BET FN Total Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount.';
                BlankZero = true;
            }
            field("Total Amount (LCY)"; "BET FN Total Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY).';
                BlankZero = true;
            }
            field("Transport Method"; "BET FN Transport Method")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Method.';
            }
            field("Transport Reference"; "BET FN Transport Reference")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Reference.';
            }
            field("Est. Time of Departure ETD"; "BET FN Estimated Time Of Dep")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Est. Time of Departure ETD".';
            }
            field("Port of Departure"; "BET FN Port Of Departure")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Port of Departure.';
            }
            field("Port of Arrival"; "BET FN Port Of Arrival")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Port of Arrival.';
            }
            field("Estimated Time of Arrival ETA"; "BET FN Estimated Time Of Arriv")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
            }
            field("Bill of Lading No."; "BET FN Bill Of Freight No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bill of Lading No.';
            }
            field("Container Type"; "BET FN Container Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Container Type.';
            }
            field("Container No."; "BET FN Container No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Container No.';
            }
            field("Customs Registration No."; "BET FN Customers Regn No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customs Registration No.';
            }
            field("No. of Boxes"; "BET FN No Of Boxes")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Boxes.';
            }
            field("Type of shipment"; "BET FN Type Of Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Type of shipment.';
            }
            field("Unit Volume"; "BET FN Unit Volume")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Unit Volume.';
            }
            field(Weight; "BET FN Weight")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Weight.';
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
                ApplicationArea = All;
                Caption = 'Qualitätskontrollen';
                Tooltip = 'Qualitätskontrollen';
                Image = Documents;
                RunObject = Page "BET FN Quality Checksum";
                RunPageLink = "Posted Whse. Receipt No." = FIELD("No.");
            }
        }
    }
}
