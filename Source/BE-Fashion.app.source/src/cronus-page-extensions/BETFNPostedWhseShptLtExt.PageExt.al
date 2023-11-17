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
                ToolTip = 'Specifies the Destination No.';
            }
        }

        addafter("Shipment Date")
        {
            field("BET FN Total Quantity"; Rec."BET FN Total Quantity")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Total Quantity.';
            }
            field("BET FN Charge Forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the Charge is forwarded.';
                Editable = false;
            }
            field("BET FN Shipment Consoldt No"; Rec."BET FN Shipment Consoldt No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipping Consolidation No.';
                Editable = false;
            }
            field("BET FN Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Customer Name.';
            }
            field("BET FN Ship To Code"; Rec."BET FN Ship To Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to Code.';
            }
            field("BET FN Ship To Name"; Rec."BET FN Ship To Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to Name.';
            }
            field("BET FN Ship To Name 2"; Rec."BET FN Ship To Name 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to Name 2.';
            }
            field("BET FN Ship To Address"; Rec."BET FN Ship To Address")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to Address.';
            }
            field("BET FN Ship To Address 2"; Rec."BET FN Ship To Address 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to Address 2.';
            }
            field("BET FN Ship To City"; Rec."BET FN Ship To City")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to City.';
            }
            field("BET FN Ship To Contact"; Rec."BET FN Ship To Contact")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to Contact.';
            }
            field("BET FN Ship To Posting Code"; Rec."BET FN Ship To Posting Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to Post Code.';
            }
            field("BET FN Ship To County"; Rec."BET FN Ship To County")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to County.';
            }
            field("BET FN Ship To Cntry Rgn Code"; Rec."BET FN Ship To Cntry Rgn Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ship-to Country/Region Code.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Payment Terms Code"; Rec."BET FN Payment Terms Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Code.';
            }
            field("BET FN Payment Method Code"; Rec."BET FN Payment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Currency Code.';
            }
            field("BET FN Picking List Printed"; Rec."BET FN Picking List Printed")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the Pickinglist was printed.';
            }
            field("BET FN First Print D Pickg Lt"; Rec."BET FN First Print D Pickg Lt")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the first printing date of the Pickinglist.';
            }
            field("BET FN No Printed"; Rec."BET FN No Printed")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of prints.';
                BlankZero = true;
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
            field("BET FN Allocation Document No"; Rec."BET FN Allocation Document No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Allocation Document No.';
            }
            field("BET FN Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if Collective Delivery is used.';
            }
            field("BET FN 2MP Whse Activ Doc"; Rec."BET FN 2MP Whse Activ Doc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the "2 Step Multip. Whse. Act. Doc.".';
                Editable = false;
            }
            field("BET FN 2MP Pstd Whse Activ Doc"; Rec."BET FN 2MP Pstd Whse Activ Doc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the "2 Step Multip. P. W. Act. Doc.".';
                Editable = false;
            }
            field("BET FN 2MP Pick From Bin"; Rec."BET FN 2MP Pick From Bin")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the "2 Step Multip. Pick From Bin".';
                Editable = false;
            }
            field("BET FN 1MP Document No"; Rec."BET FN 1MP Document No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the "1 Step Multip. Doc. No.".';
            }
        }
    }
}
