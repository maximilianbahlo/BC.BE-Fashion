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
            field("BET FN Canceled"; Rec."BET FN Canceled")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the record is canceled.';
            }
        }

        addlast(Control1)
        {
            field("BET FN Destination Type"; Rec."BET FN Destination Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Destination Type.';
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Destination No.';
            }
            field("BET FN Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Destination Name.';
            }
            field("BET FN Vendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Shipment No.';
            }
            field("BET FN Vendor Invoice No"; Rec."BET FN Vendor Invoice No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Invoice No.';
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Currency Code.';
            }
            field("BET FN Total Quantity"; Rec."BET FN Total Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Total Quantity.';
                DecimalPlaces = 0 : 2;
            }
            field("BET FN Total Amount"; Rec."BET FN Total Amount")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Total Amount.';
                BlankZero = true;
            }
            field("BET FN Total Amount LCY"; Rec."BET FN Total Amount LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Total Amount (LCY).';
                BlankZero = true;
            }
            field("BET FN Transport Method"; Rec."BET FN Transport Method")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Transport Method.';
            }
            field("BET FN Transport Reference"; Rec."BET FN Transport Reference")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Transport Reference.';
            }
            field("BET FN Estimated Time Of Dep"; Rec."BET FN Estimated Time Of Dep")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the "Est. Time of Departure ETD".';
            }
            field("BET FN Port Of Departure"; Rec."BET FN Port Of Departure")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Port of Departure.';
            }
            field("BET FN Port Of Arrival"; Rec."BET FN Port Of Arrival")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Port of Arrival.';
            }
            field("BET FN Estimated Time Of Arriv"; Rec."BET FN Estimated Time Of Arriv")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the "Estimated Time of Arrival ETA".';
            }
            field("BET FN Bill Of Freight No"; Rec."BET FN Bill Of Freight No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bill of Lading No.';
            }
            field("BET FN Container Type"; Rec."BET FN Container Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Container Type.';
            }
            field("BET FN Container No"; Rec."BET FN Container No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Container No.';
            }
            field("BET FN Customers Regn No"; Rec."BET FN Customers Regn No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Customs Registration No.';
            }
            field("BET FN No Of Boxes"; Rec."BET FN No Of Boxes")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of Boxes.';
            }
            field("BET FN Type Of Shipment"; Rec."BET FN Type Of Shipment")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Type of shipment.';
            }
            field("BET FN Unit Volume"; Rec."BET FN Unit Volume")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Unit Volume.';
            }
            field("BET FN Weight"; Rec."BET FN Weight")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Weight.';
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
            action("BET FN Quality Checks")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                ToolTip = 'Quality Checks';
                Image = Documents;
                RunObject = page "BET FN Quality Checksum";
                RunPageLink = "Posted Whse. Receipt No." = field("No.");
            }
        }
    }
}
