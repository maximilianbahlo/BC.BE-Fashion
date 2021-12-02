/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138636 "BET FN Purchase Stats Entrs"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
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
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Location Group"; Rec."Location Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Group.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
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
                field(Agent; Rec.Agent)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent.';
                }
                field(Customer; Rec.Customer)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer.';
                }
                field(FDim1; Rec.FDim1)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 1.';
                }
                field(FDim2; Rec.FDim2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 2.';
                }
                field(FDim3; Rec.FDim3)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 3.';
                }
                field(FDim4; Rec.FDim4)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 4.';
                }
                field(FDim5; Rec.FDim5)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 5.';
                }
                field(FDim6; Rec.FDim6)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 6.';
                }
                field(FDim7; Rec.FDim7)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 7.';
                }
                field(FDim8; Rec.FDim8)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 8.';
                }
                field(FDim9; Rec.FDim9)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 9.';
                }
                field(FDim10; Rec.FDim10)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fashion Dimension 10.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Outst. Gross Sales Amt. (LCY)"; Rec."Outst. Gross Sales Amt. (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Gross Sales Amount (LCY).';
                }
                field("Net Outstanding Amount (LCY)"; Rec."Net Outstanding Amount (LCY)")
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

    trigger OnOpenPage()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        MainWaregroupVisible := BETFNFashionCheckMgt.GetMainWaregroupFieldVisibility(Page::"BET FN Purchase Stats Entrs");
        DivisionVisible := BETFNFashionCheckMgt.GetDivisionFieldVisibility(Page::"BET FN Purchase Stats Entrs");
    end;

    var
        MainWaregroupVisible: Boolean;
        DivisionVisible: Boolean;
}

