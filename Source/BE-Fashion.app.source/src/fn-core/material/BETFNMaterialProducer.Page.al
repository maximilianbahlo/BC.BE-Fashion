/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5138718 "BET FN Material Producer"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Material Producer';
    PageType = List;
    SourceTable = "BET FN Material Producer";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                }
                field("Search Name"; Rec."Search Name")
                {
                    ToolTip = 'Specifies the Search Name.';
                }
                field("Buy-From Vendor No."; Rec."Buy-From Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-From Vendor No.';
                }
                field("Buy-From Vendor Name"; Rec."Buy-From Vendor Name")
                {
                    ToolTip = 'Specifies the Buy-From Vendor Name.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field(Comment; Rec.Comment)
                {
                    ToolTip = 'Specifies the Comment.';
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

