page 5138632 "Fashion Statistic Entries"
{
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
                }
                field(Company; Company)
                {
                }
                field("Entry Source Type"; "Entry Source Type")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Country Code"; "Country Code")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field(Division; Division)
                {
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field(Customer; Customer)
                {
                }
                field(Brand; Brand)
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field(Season; Season)
                {
                }
                field("S Quantity"; "S Quantity")
                {
                }
                field("S Cost Amount"; "S Cost Amount")
                {
                }
                field("S Inventory Value Sales"; "S Inventory Value Sales")
                {
                }
                field("S Realized Gross Sales Amount"; "S Realized Gross Sales Amount")
                {
                }
                field("S Discount Amount Gross"; "S Discount Amount Gross")
                {
                }
                field("S Discount Amount Gross S."; "S Discount Amount Gross S.")
                {
                }
                field("S Realized GSP Reduction"; "S Realized GSP Reduction")
                {
                }
                field("S Change in GS-Prices"; "S Change in GS-Prices")
                {
                }
                field("S Real. Net Sales Amount"; "S Real. Net Sales Amount")
                {
                }
                field("P Quantity"; "P Quantity")
                {
                }
                field("P Cost Amount"; "P Cost Amount")
                {
                }
                field("P Inventory Value Sales"; "P Inventory Value Sales")
                {
                }
                field("A Quantity"; "A Quantity")
                {
                }
                field("A Cost Amount"; "A Cost Amount")
                {
                }
                field("A Inventory Value Sales"; "A Inventory Value Sales")
                {
                }
                field("T Quantity"; "T Quantity")
                {
                }
                field("T Cost Amount"; "T Cost Amount")
                {
                }
                field("T Inventory Value Sales"; "T Inventory Value Sales")
                {
                }
                field("I Quantity"; "I Quantity")
                {
                }
                field("I Cost Amount"; "I Cost Amount")
                {
                }
                field("I Inventory Value Sales"; "I Inventory Value Sales")
                {
                }
                field("D Inventory Value Sales"; "D Inventory Value Sales")
                {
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

