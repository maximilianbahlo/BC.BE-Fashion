page 5079349 "Sales Bonus Entries"
{
    Caption = 'Sales Bonus Entries';
    Editable = false;
    PageType = List;
    SourceTable = "Sales Bonus Entry";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Line No"; "Line No")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Salespers./Purch. Code"; "Salespers./Purch. Code")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("External Document No."; "External Document No.")
                {
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Realized Gross Sales Amount"; "Realized Gross Sales Amount")
                {
                }
                field("Bonus Code"; "Bonus Code")
                {
                }
                field(Description; Description)
                {
                }
                field(Amount; Amount)
                {
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                }
                field("Value Entry No."; "Value Entry No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

