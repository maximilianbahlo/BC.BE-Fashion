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
            field("Destination No."; Rec."BET FN Destination No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
        }

        addafter("Shipment Date")
        {
            field("Total Quantity"; Rec."BET FN Total Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity.';
            }
            field("Charge forward"; Rec."BET FN Charge Forward")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Charge is forwarded.';
                Editable = false;
            }
            field("Ship. Consolidation No."; Rec."BET FN Shipment Consoldt No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Consolidation No.';
                Editable = false;
            }
            field("Customer Name"; Rec."BET FN Customer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Name.';
            }
            field("Ship-to Code"; Rec."BET FN Ship To Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Code.';
            }
            field("Ship-to Name"; Rec."BET FN Ship To Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name.';
            }
            field("Ship-to Name 2"; Rec."BET FN Ship To Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name 2.';
            }
            field("Ship-to Address"; Rec."BET FN Ship To Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address.';
            }
            field("Ship-to Address 2"; Rec."BET FN Ship To Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address 2.';
            }
            field("Ship-to City"; Rec."BET FN Ship To City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to City.';
            }
            field("Ship-to Contact"; Rec."BET FN Ship To Contact")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Contact.';
            }
            field("Ship-to Post Code"; Rec."BET FN Ship To Posting Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Post Code.';
            }
            field("Ship-to County"; Rec."BET FN Ship To County")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to County.';
            }
            field("Ship-to Country/Region Code"; Rec."BET FN Ship To Cntry Rgn Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Country/Region Code.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Payment Terms Code"; Rec."BET FN Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("Payment Method Code"; Rec."BET FN Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Currency Code"; Rec."BET FN Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Pickinglist Printed"; Rec."BET FN Picking List Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Pickinglist was printed.';
            }
            field("First Printdate Pickinglist"; Rec."BET FN First Print D Pickg Lt")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the first printing date of the Pickinglist.';
            }
            field("No. Printed"; Rec."BET FN No Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of prints.';
                BlankZero = true;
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
            field("Allocation Document No."; Rec."BET FN Allocation Document No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Allocation Document No.';
            }
            field("Collective Delivery"; Rec."BET FN Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
            }
            field("2 Step Multip. Whse. Act. Doc."; Rec."BET FN 2MP Whse Activ Doc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "2 Step Multip. Whse. Act. Doc.".';
                Editable = false;
            }
            field("2 Step Multip. P. W. Act. Doc."; Rec."BET FN 2MP Pstd Whse Activ Doc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "2 Step Multip. P. W. Act. Doc.".';
                Editable = false;
            }
            field("2 Step Multip. Pick From Bin"; Rec."BET FN 2MP Pick From Bin")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "2 Step Multip. Pick From Bin".';
                Editable = false;
            }
            field("1 Step Multip. Doc. No."; Rec."BET FN 1MP Document No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "1 Step Multip. Doc. No.".';
            }
        }
    }
}
