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
                field("Creation Date"; Rec."Creation Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#32150 Pending removal - field will be replaced by System field.';
                    ObsoleteTag = '24.2';
                }
                field("Creation DateTime"; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Item No."; Rec."Item No.")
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

