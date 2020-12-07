/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138636 "BET FN Purchase Stats Entrs"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Purchase Statistic Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Purchase Statistic Ent";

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
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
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
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Location Group"; "Location Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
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
                field(Agent; Agent)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent.';
                }
                field(Customer; Customer)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer.';
                }
                field(FDim1; FDim1)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 1.';
                }
                field(FDim2; FDim2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 2.';
                }
                field(FDim3; FDim3)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 3.';
                }
                field(FDim4; FDim4)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 4.';
                }
                field(FDim5; FDim5)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 5.';
                }
                field(FDim6; FDim6)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 6.';
                }
                field(FDim7; FDim7)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 7.';
                }
                field(FDim8; FDim8)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 8.';
                }
                field(FDim9; FDim9)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 9.';
                }
                field(FDim10; FDim10)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 10.';
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Outst. Gross Sales Amt. (LCY)"; "Outst. Gross Sales Amt. (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Gross Sales Amount (LCY).';
                }
                field("Net Outstanding Amount (LCY)"; "Net Outstanding Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Net Outstanding Amount (LCY).';
                }
            }
        }
    }

    actions
    {
    }
}

