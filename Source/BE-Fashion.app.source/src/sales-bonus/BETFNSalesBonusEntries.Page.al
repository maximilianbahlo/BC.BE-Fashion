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
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Line No"; Rec."Line No")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Salespers./Purch. Code"; Rec."Salespers./Purch. Code")
                {
                    ToolTip = 'Specifies the Salespers./Purch. Code.';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the User ID.';
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ToolTip = 'Specifies the External Document No.';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No.';
                }
                field("Realized Gross Sales Amount"; Rec."Realized Gross Sales Amount")
                {
                    ToolTip = 'Specifies the Realized Gross Sales Amount.';
                }
                field("Bonus Code"; Rec."Bonus Code")
                {
                    ToolTip = 'Specifies the Bonus Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the Amount.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ToolTip = 'Specifies the Item Ledger Entry No.';
                }
                field("Value Entry No."; Rec."Value Entry No.")
                {
                    ToolTip = 'Specifies the Value Entry No.';
                }
            }
        }
    }

    actions
    {
    }
}

