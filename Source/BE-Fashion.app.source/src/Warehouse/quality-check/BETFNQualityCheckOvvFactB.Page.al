/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232678 "BET FN Quality Check Ovv FactB"
{
    Caption = 'Quality Check Overview Factbox';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Quality Check Header";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("Creation DateTime"; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Item No."; Rec."Item No.")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#42555 - field will be removed from page';
                    ObsoleteTag = '26.5';
                }
                field("Quality Check Rating"; Rec."Quality Check Rating")
                {
                }
                field("Tech. Status Comment"; Rec."Tech. Status Comment")
                {
                    ToolTip = 'Specifies the Tech. Status Comment.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Open Document")
            {
                Caption = 'Open Document';
                ToolTip = 'Open Document';
                Image = CheckList;
                RunObject = page "BET FN Quality Check";
                RunPageLink = "No." = field("No.");
            }
        }
    }
}

