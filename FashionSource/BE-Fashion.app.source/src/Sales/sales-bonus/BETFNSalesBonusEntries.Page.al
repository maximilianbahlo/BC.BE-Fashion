/// <summary>
/// [sales-bonus]
/// Modules: 
/// </summary>
page 5079349 "BET FN Sales Bonus Entries"
{
    AccessByPermission = tabledata "BET FN Sales Bonus" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Sales Bonus Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Sales Bonus Entry";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Line No"; Rec."Line No")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Salespers./Purch. Code"; Rec."Salespers./Purch. Code")
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("External Document No."; Rec."External Document No.")
                {
                }
                field("Serial No."; Rec."Serial No.")
                {
                }
                field("Realized Gross Sales Amount"; Rec."Realized Gross Sales Amount")
                {
                }
                field("Bonus Code"; Rec."Bonus Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                }
                field("Value Entry No."; Rec."Value Entry No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

