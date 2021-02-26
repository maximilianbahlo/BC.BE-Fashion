/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079234 "BET FN Warehouse Receipts Ext" extends "Warehouse Receipts"
{
    layout
    {
        addafter("Assignment Date")
        {
            field("Destination Type"; Rec."BET FN Destination Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Type.';
            }
            field("Destination No."; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
            field("Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination Name.';
            }
            field("Vendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Shipment No.';
            }
            field("Vendor Invoice No."; Rec."BET FN Vendor Invoice No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Invoice No.';
            }
            field("Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Total Quantity"; Rec."BET FN Total Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity.';
                BlankZero = true;
                DecimalPlaces = 0 : 2;
            }
            field("Total Amount"; Rec."BET FN Total Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount.';
                BlankZero = true;
            }
            field("Total Amount (LCY)"; Rec."BET FN Total Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY).';
                BlankZero = true;
            }
            field("Total Quantity To Receive"; Rec."BET FN Total Quantity To Rc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity To Receive.';
                DecimalPlaces = 0 : 2;
            }
            field("Total Amount  To Receive"; Rec."BET FN Total Amount To Receive")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount  To Receive.';
                BlankZero = true;
            }
            field("Total Amount (LCY)  To Receive"; Rec."BET FN Total Amount LCY To Rc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Amount (LCY)  To Receive.';
                BlankZero = true;
            }
            field("Transport Method"; Rec."BET FN Transport Method")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Method.';
            }
            field("Transport Reference"; Rec."BET FN Transport Reference")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Transport Reference.';
            }
            field("Est. Time of Departure ETD"; Rec."BET FN Estimated Time Of Dep")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Est. Time of Departure ETD".';
            }
            field("Port of Departure"; Rec."BET FN Port Of Departure")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Port of Departure.';
            }
            field("Port of Arrival"; Rec."BET FN Port Of Arrival")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Port of Arrival.';
            }
            field("Estimated Time of Arrival ETA"; Rec."BET FN Estimated Time Of Arriv")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
            }
            field("Bill of Lading No."; Rec."BET FN Bill Of Freight No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bill of Lading No.';
            }
            field("Container Type"; Rec."BET FN Container Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Container Type.';
            }
            field("Container No."; Rec."BET FN Container No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Container No.';
            }
            field("Customs Registration No."; Rec."BET FN Customers Regn No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customs Registration No.';
            }
            field("No. of Boxes"; Rec."BET FN No Of Boxes")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of Boxes.';
            }
            field("Type of shipment"; Rec."BET FN Type Of Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Type of shipment.';
            }
            field("Unit Volume"; Rec."BET FN Unit Volume")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Unit Volume.';
            }
            field(Weight; Rec."BET FN Weight")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Weight.';
            }
        }
    }
}
