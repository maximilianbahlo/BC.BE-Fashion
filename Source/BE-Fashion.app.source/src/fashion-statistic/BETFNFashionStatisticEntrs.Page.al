/// <summary>
/// [fashion-statistic]
/// Modules: 
/// </summary>
page 5138632 "BET FN Fashion Statistic Entrs"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Fashion Statistic Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Fashion Statistic Entry";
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
                    Tooltip = 'Specifies the Entry No.';
                }
                field(Company; Company)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company.';
                }
                field("Entry Source Type"; "Entry Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Source Type.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Country Code"; "Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Code.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Division; Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field(Customer; Customer)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer.';
                }
                field(Brand; Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("S Quantity"; "S Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Quantity.';
                }
                field("S Cost Amount"; "S Cost Amount")
                {
                    Tooltip = 'Specifies the S Cost Amount.';
                    ApplicationArea = All;
                }
                field("S Inventory Value Sales"; "S Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Inventory Value Sales.';
                }
                field("S Realized Gross Sales Amount"; "S Realized Gross Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Realized Gross Sales Amount.';
                }
                field("S Discount Amount Gross"; "S Discount Amount Gross")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Discount Amount Gross.';
                }
                field("S Discount Amount Gross S."; "S Discount Amount Gross S.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Discount Amount Gross S..';
                }
                field("S Realized GSP Reduction"; "S Realized GSP Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Realized GSP Reduction.';
                }
                field("S Change in GS-Prices"; "S Change in GS-Prices")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Change in GS-Prices.';
                }
                field("S Real. Net Sales Amount"; "S Real. Net Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Real. Net Sales Amount.';
                }
                field("P Quantity"; "P Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the P Quantity.';
                }
                field("P Cost Amount"; "P Cost Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the P Cost Amount.';
                }
                field("P Inventory Value Sales"; "P Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the P Inventory Value Sales.';
                }
                field("A Quantity"; "A Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the A Quantity.';
                }
                field("A Cost Amount"; "A Cost Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the A Cost Amount.';
                }
                field("A Inventory Value Sales"; "A Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the A Inventory Value Sales.';
                }
                field("T Quantity"; "T Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the T Quantity.';
                }
                field("T Cost Amount"; "T Cost Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the T Cost Amount.';
                }
                field("T Inventory Value Sales"; "T Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the T Inventory Value Sales.';
                }
                field("I Quantity"; "I Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I Quantity.';
                }
                field("I Cost Amount"; "I Cost Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I Cost Amount.';
                }
                field("I Inventory Value Sales"; "I Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I Inventory Value Sales.';
                }
                field("D Inventory Value Sales"; "D Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the D Inventory Value Sales.';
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

