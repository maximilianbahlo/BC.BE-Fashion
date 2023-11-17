/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079287 "BET FN Stock Shlf Prot Hdr Lt"
{
    ApplicationArea = All;
    Caption = 'Stockt. Shelf Pr. Header List';
    CardPageId = "BET FN Stocktaking Shelf Prot";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Stock Shlf Prot Hdr";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

