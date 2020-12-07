/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
page 5079349 "BET FN Sales Bonus Entries"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Sales Bonus Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Sales Bonus Entry";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Line No"; "Line No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Salespers./Purch. Code"; "Salespers./Purch. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salespers./Purch. Code.';
                }
                field("User ID"; "User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("External Document No."; "External Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the External Document No.';
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                }
                field("Realized Gross Sales Amount"; "Realized Gross Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Amount.';
                }
                field("Bonus Code"; "Bonus Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bonus Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Value Entry No."; "Value Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value Entry No.';
                }
            }
        }
    }

    actions
    {
    }
}

