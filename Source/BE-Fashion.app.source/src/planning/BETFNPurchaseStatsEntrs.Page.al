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
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
                field(Division; Rec.Division)
                {
                    ToolTip = 'Specifies the Division.';
                    Visible = DivisionVisible;
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ToolTip = 'Specifies the Main Waregroup.';
                    Visible = MainWaregroupVisible;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Location Group"; Rec."Location Group")
                {
                    ToolTip = 'Specifies the Location Group.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field(Brand; Rec.Brand)
                {
                    ToolTip = 'Specifies the Brand.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field(Agent; Rec.Agent)
                {
                    ToolTip = 'Specifies the Agent.';
                }
                field(Customer; Rec.Customer)
                {
                    ToolTip = 'Specifies the Customer.';
                }
                field(FDim1; Rec.FDim1)
                {
                    ToolTip = 'Specifies the Fashion Dimension 1.';
                }
                field(FDim2; Rec.FDim2)
                {
                    ToolTip = 'Specifies the Fashion Dimension 2.';
                }
                field(FDim3; Rec.FDim3)
                {
                    ToolTip = 'Specifies the Fashion Dimension 3.';
                }
                field(FDim4; Rec.FDim4)
                {
                    ToolTip = 'Specifies the Fashion Dimension 4.';
                }
                field(FDim5; Rec.FDim5)
                {
                    ToolTip = 'Specifies the Fashion Dimension 5.';
                }
                field(FDim6; Rec.FDim6)
                {
                    ToolTip = 'Specifies the Fashion Dimension 6.';
                }
                field(FDim7; Rec.FDim7)
                {
                    ToolTip = 'Specifies the Fashion Dimension 7.';
                }
                field(FDim8; Rec.FDim8)
                {
                    ToolTip = 'Specifies the Fashion Dimension 8.';
                }
                field(FDim9; Rec.FDim9)
                {
                    ToolTip = 'Specifies the Fashion Dimension 9.';
                }
                field(FDim10; Rec.FDim10)
                {
                    ToolTip = 'Specifies the Fashion Dimension 10.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the Outstanding Quantity.';
                }
                field("Outst. Gross Sales Amt. (LCY)"; Rec."Outst. Gross Sales Amt. (LCY)")
                {
                    ToolTip = 'Specifies the Outstanding Gross Sales Amount (LCY).';
                }
                field("Net Outstanding Amount (LCY)"; Rec."Net Outstanding Amount (LCY)")
                {
                    ToolTip = 'Specifies the Net Outstanding Amount (LCY).';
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
        DivisionVisible: Boolean;
        MainWaregroupVisible: Boolean;
}

