/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407864 "Posted Whse. Shipment List Ext" extends "Posted Whse. Shipment List"
{
    layout
    {
        addafter("Bin Code")
        {
            field("Destination No."; "Destination No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Destination No.';
            }
        }

        addafter("Shipment Date")
        {
            field("Total Quantity"; "Total Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Total Quantity.';
            }
            field("Charge forward"; "Charge forward")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Charge is forwarded.';
                Editable = false;
            }
            field("Ship. Consolidation No."; "Ship. Consolidation No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Consolidation No.';
                Editable = false;
            }
            field("Customer Name"; "Customer Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Name.';
            }
            field("Ship-to Code"; "Ship-to Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Code.';
            }
            field("Ship-to Name"; "Ship-to Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name.';
            }
            field("Ship-to Name 2"; "Ship-to Name 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Name 2.';
            }
            field("Ship-to Address"; "Ship-to Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address.';
            }
            field("Ship-to Address 2"; "Ship-to Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Address 2.';
            }
            field("Ship-to City"; "Ship-to City")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to City.';
            }
            field("Ship-to Contact"; "Ship-to Contact")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Contact.';
            }
            field("Ship-to Post Code"; "Ship-to Post Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Post Code.';
            }
            field("Ship-to County"; "Ship-to County")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to County.';
            }
            field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Ship-to Country/Region Code.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Payment Terms Code"; "Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Currency Code"; "Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Pickinglist Printed"; "Pickinglist Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Pickinglist was printed.';
            }
            field("First Printdate Pickinglist"; "First Printdate Pickinglist")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the first printing date of the Pickinglist.';
            }
            field("No. Printed"; "No. Printed")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the number of prints.';
                BlankZero = true;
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
            field("Allocation Document No."; "Allocation Document No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Allocation Document No.';
            }
            field("Collective Delivery"; "Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
            }
            field("2 Step Multip. Whse. Act. Doc."; "2 Step Multip. Whse. Act. Doc.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "2 Step Multip. Whse. Act. Doc.".';
                Editable = false;
            }
            field("2 Step Multip. P. W. Act. Doc."; "2 Step Multip. P. W. Act. Doc.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "2 Step Multip. P. W. Act. Doc.".';
                Editable = false;
            }
            field("2 Step Multip. Pick From Bin"; "2 Step Multip. Pick From Bin")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "2 Step Multip. Pick From Bin".';
                Editable = false;
            }
            field("1 Step Multip. Doc. No."; "1 Step Multip. Doc. No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "1 Step Multip. Doc. No.".';
            }
        }
    }
}
