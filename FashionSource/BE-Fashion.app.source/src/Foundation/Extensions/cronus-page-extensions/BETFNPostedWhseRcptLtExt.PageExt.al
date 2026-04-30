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
                Visible = false;
            }
        }

        addlast(Control1)
        {
            field("BET FN Destination Type"; Rec."BET FN Destination Type")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Destination Name"; Rec."BET FN Destination Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Vendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Shipment No.';
                Visible = false;
            }
            field("BET FN Vendor Invoice No"; Rec."BET FN Vendor Invoice No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Total Quantity"; Rec."BET FN Total Quantity")
            {
                ApplicationArea = All;
                DecimalPlaces = 0 : 2;
                Visible = false;
            }
            field("BET FN Total Amount"; Rec."BET FN Total Amount")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = false;
            }
            field("BET FN Total Amount LCY"; Rec."BET FN Total Amount LCY")
            {
                ApplicationArea = All;
                BlankZero = true;
                Visible = false;
            }
            field("BET FN Transport Method"; Rec."BET FN Transport Method")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Transport Reference"; Rec."BET FN Transport Reference")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Estimated Time Of Dep"; Rec."BET FN Estimated Time Of Dep")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Port Of Departure"; Rec."BET FN Port Of Departure")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Port Of Arrival"; Rec."BET FN Port Of Arrival")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Estimated Time Of Arriv"; Rec."BET FN Estimated Time Of Arriv")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Bill Of Freight No"; Rec."BET FN Bill Of Freight No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Container Type"; Rec."BET FN Container Type")
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#47518. Pending removal - Reason: Replaced by "BET FN Container Type 2" with newly linked table "BET FN Container Type" to allow extensibility.';
                ObsoleteTag = '27.4';
                ApplicationArea = All;
                Visible = false;
                Enabled = false;
                Editable = false;
            }
            field("BET FN Container Type 2"; Rec."BET FN Container Type 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Container No"; Rec."BET FN Container No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Customers Regn No"; Rec."BET FN Customers Regn No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN No Of Boxes"; Rec."BET FN No Of Boxes")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Type Of Shipment"; Rec."BET FN Type Of Shipment")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Unit Volume"; Rec."BET FN Unit Volume")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Weight"; Rec."BET FN Weight")
            {
                ApplicationArea = All;
                Visible = false;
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
