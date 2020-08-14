page 5138632 "Fashion Statistic Entries"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Fashion Statistic Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Fashion Statistic Entry";
    SourceTableView = SORTING("Entry No.");

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                }
                field(Company; Company)
                {
                    ApplicationArea = All;
                }
                field("Entry Source Type"; "Entry Source Type")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Country Code"; "Country Code")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                }
                field(Division; Division)
                {
                    ApplicationArea = All;
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                    ApplicationArea = All;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                }
                field(Customer; Customer)
                {
                    ApplicationArea = All;
                }
                field(Brand; Brand)
                {
                    ApplicationArea = All;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                }
                field("S Quantity"; "S Quantity")
                {
                    ApplicationArea = All;
                }
                field("S Cost Amount"; "S Cost Amount")
                {
                    ApplicationArea = All;
                }
                field("S Inventory Value Sales"; "S Inventory Value Sales")
                {
                    ApplicationArea = All;
                }
                field("S Realized Gross Sales Amount"; "S Realized Gross Sales Amount")
                {
                    ApplicationArea = All;
                }
                field("S Discount Amount Gross"; "S Discount Amount Gross")
                {
                    ApplicationArea = All;
                }
                field("S Discount Amount Gross S."; "S Discount Amount Gross S.")
                {
                    ApplicationArea = All;
                }
                field("S Realized GSP Reduction"; "S Realized GSP Reduction")
                {
                    ApplicationArea = All;
                }
                field("S Change in GS-Prices"; "S Change in GS-Prices")
                {
                    ApplicationArea = All;
                }
                field("S Real. Net Sales Amount"; "S Real. Net Sales Amount")
                {
                    ApplicationArea = All;
                }
                field("P Quantity"; "P Quantity")
                {
                    ApplicationArea = All;
                }
                field("P Cost Amount"; "P Cost Amount")
                {
                    ApplicationArea = All;
                }
                field("P Inventory Value Sales"; "P Inventory Value Sales")
                {
                    ApplicationArea = All;
                }
                field("A Quantity"; "A Quantity")
                {
                    ApplicationArea = All;
                }
                field("A Cost Amount"; "A Cost Amount")
                {
                    ApplicationArea = All;
                }
                field("A Inventory Value Sales"; "A Inventory Value Sales")
                {
                    ApplicationArea = All;
                }
                field("T Quantity"; "T Quantity")
                {
                    ApplicationArea = All;
                }
                field("T Cost Amount"; "T Cost Amount")
                {
                    ApplicationArea = All;
                }
                field("T Inventory Value Sales"; "T Inventory Value Sales")
                {
                    ApplicationArea = All;
                }
                field("I Quantity"; "I Quantity")
                {
                    ApplicationArea = All;
                }
                field("I Cost Amount"; "I Cost Amount")
                {
                    ApplicationArea = All;
                }
                field("I Inventory Value Sales"; "I Inventory Value Sales")
                {
                    ApplicationArea = All;
                }
                field("D Inventory Value Sales"; "D Inventory Value Sales")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
            }
        }
    }
}

