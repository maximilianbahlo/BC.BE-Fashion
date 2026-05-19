/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407864 "BET FN Posted Whse Shpt Lt Ext" extends "Posted Whse. Shipment List"
{
    layout
    {
        addafter("Bin Code")
        {
            field("BET FN Destination No"; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shipment Date")
        {
            field("BET FN Total Quantity"; Rec."BET FN Total Quantity")
            {
                ApplicationArea = All;
            }
            field("BET FN Charge Forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN Shipment Consoldt No"; Rec."BET FN Shipment Consoldt No")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Code"; Rec."BET FN Ship To Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Name"; Rec."BET FN Ship To Name")
            {
                ApplicationArea = All;
            }
            field("BET FN Ship To Name 2"; Rec."BET FN Ship To Name 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Address"; Rec."BET FN Ship To Address")
            {
                ApplicationArea = All;
            }
            field("BET FN Ship To Address 2"; Rec."BET FN Ship To Address 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To City"; Rec."BET FN Ship To City")
            {
                ApplicationArea = All;
            }
            field("BET FN Ship To Contact"; Rec."BET FN Ship To Contact")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Posting Code"; Rec."BET FN Ship To Posting Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To County"; Rec."BET FN Ship To County")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Ship To Cntry Rgn Code"; Rec."BET FN Ship To Cntry Rgn Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Payment Terms Code"; Rec."BET FN Payment Terms Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Payment Method Code"; Rec."BET FN Payment Method Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Picking List Printed"; Rec."BET FN Picking List Printed")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN First Print D Pickg Lt"; Rec."BET FN First Print D Pickg Lt")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN No Printed"; Rec."BET FN No Printed")
            {
                ApplicationArea = All;
                BlankZero = true;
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
            field("BET FN Allocation Document No"; Rec."BET FN Allocation Document No")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN 2MP Whse Activ Doc"; Rec."BET FN 2MP Whse Activ Doc")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN 2MP Pstd Whse Activ Doc"; Rec."BET FN 2MP Pstd Whse Activ Doc")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN 2MP Pick From Bin"; Rec."BET FN 2MP Pick From Bin")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN 1MP Document No"; Rec."BET FN 1MP Document No")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
