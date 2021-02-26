/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
page 5079349 "BET FN Sales Bonus Entries"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Line No"; Rec."Line No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Salespers./Purch. Code"; Rec."Salespers./Purch. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salespers./Purch. Code.';
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the User ID.';
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the External Document No.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                }
                field("Realized Gross Sales Amount"; Rec."Realized Gross Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Gross Sales Amount.';
                }
                field("Bonus Code"; Rec."Bonus Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bonus Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Value Entry No."; Rec."Value Entry No.")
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

