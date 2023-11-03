/// <summary>
/// [fashion-statistic]
/// Modules: 
/// </summary>
#pragma warning disable AL0432
page 5138632 "BET FN Fashion Statistic Entrs"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Fashion Statistic Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Fashion Statistic Entry";
    SourceTableView = sorting("Entry No.");

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field(Company; Rec.Company)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Company.';
                }
                field("Entry Source Type"; Rec."Entry Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Source Type.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Country Code"; Rec."Country Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country Code.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field(Customer; Rec.Customer)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer.';
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("S Quantity"; Rec."S Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Quantity.';
                }
                field("S Cost Amount"; Rec."S Cost Amount")
                {
                    Tooltip = 'Specifies the S Cost Amount.';
                    ApplicationArea = All;
                }
                field("S Inventory Value Sales"; Rec."S Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Inventory Value Sales.';
                }
                field("S Realized Gross Sales Amount"; Rec."S Realized Gross Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Realized Gross Sales Amount.';
                }
                field("S Discount Amount Gross"; Rec."S Discount Amount Gross")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Discount Amount Gross.';
                }
                field("S Discount Amount Gross S."; Rec."S Discount Amount Gross S.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Discount Amount Gross S..';
                }
                field("S Realized GSP Reduction"; Rec."S Realized GSP Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Realized GSP Reduction.';
                }
                field("S Change in GS-Prices"; Rec."S Change in GS-Prices")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Change in GS-Prices.';
                }
                field("S Real. Net Sales Amount"; Rec."S Real. Net Sales Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the S Real. Net Sales Amount.';
                }
                field("P Quantity"; Rec."P Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the P Quantity.';
                }
                field("P Cost Amount"; Rec."P Cost Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the P Cost Amount.';
                }
                field("P Inventory Value Sales"; Rec."P Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the P Inventory Value Sales.';
                }
                field("A Quantity"; Rec."A Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the A Quantity.';
                }
                field("A Cost Amount"; Rec."A Cost Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the A Cost Amount.';
                }
                field("A Inventory Value Sales"; Rec."A Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the A Inventory Value Sales.';
                }
                field("T Quantity"; Rec."T Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the T Quantity.';
                }
                field("T Cost Amount"; Rec."T Cost Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the T Cost Amount.';
                }
                field("T Inventory Value Sales"; Rec."T Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the T Inventory Value Sales.';
                }
                field("I Quantity"; Rec."I Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I Quantity.';
                }
                field("I Cost Amount"; Rec."I Cost Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I Cost Amount.';
                }
                field("I Inventory Value Sales"; Rec."I Inventory Value Sales")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the I Inventory Value Sales.';
                }
                field("D Inventory Value Sales"; Rec."D Inventory Value Sales")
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

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Fashion Statistic Entrs");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Fashion Statistic Entrs");
    end;

    var
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
}

