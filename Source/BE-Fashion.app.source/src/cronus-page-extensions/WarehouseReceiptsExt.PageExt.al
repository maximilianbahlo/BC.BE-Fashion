/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079234 "Warehouse Receipts Ext" extends "Warehouse Receipts"
{
    layout
    {
        addafter("Assignment Date")
        {
            field("Destination Type"; "Destination Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Type.';
            }
            field("Destination No."; "Destination No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
            field("Destination Name"; "Destination Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Name.';
            }
            field("Vendor Shipment No."; "Vendor Shipment No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Shipment No.';
            }
            field("Vendor Invoice No."; "Vendor Invoice No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Invoice No.';
            }
            field("Currency Code"; "Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Total Quantity"; "Total Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Total Amount"; "Total Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount.';
                BlankZero = true;
            }
            field("Total Amount (LCY)"; "Total Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY).';
                BlankZero = true;
            }
            field("Total Quantity To Receive"; "Total Quantity To Receive")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity To Receive.';
                DecimalPlaces = 0 : 2;
            }
            field("Total Amount  To Receive"; "Total Amount  To Receive")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount  To Receive.';
                BlankZero = true;
            }
            field("Total Amount (LCY)  To Receive"; "Total Amount (LCY)  To Receive")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY)  To Receive.';
                BlankZero = true;
            }
            field("Transport Method"; "Transport Method")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Method.';
            }
            field("Transport Reference"; "Transport Reference")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Reference.';
            }
            field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Est. Time of Departure ETD".';
            }
            field("Port of Departure"; "Port of Departure")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Port of Departure.';
            }
            field("Port of Arrival"; "Port of Arrival")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Port of Arrival.';
            }
            field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
            }
            field("Bill of Lading No."; "Bill of Lading No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bill of Lading No.';
            }
            field("Container Type"; "Container Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Container Type.';
            }
            field("Container No."; "Container No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Container No.';
            }
            field("Customs Registration No."; "Customs Registration No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customs Registration No.';
            }
            field("No. of Boxes"; "No. of Boxes")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Boxes.';
            }
            field("Type of shipment"; "Type of shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Type of shipment.';
            }
            field("Unit Volume"; "Unit Volume")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Unit Volume.';
            }
            field(Weight; Weight)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Weight.';
            }
        }
    }
}
