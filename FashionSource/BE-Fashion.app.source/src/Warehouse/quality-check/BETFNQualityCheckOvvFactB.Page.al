/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232678 "BET FN Quality Check Ovv FactB"
{
    Caption = 'Quality Check Overview Factbox';
    Editable = false;
    DeleteAllowed = false;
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
            action("New Quality Check")
            {
                Caption = 'New Quality Check';
                ToolTip = 'Create a new Quality Check entry.';
                Image = Add;
                trigger OnAction()
                var
                    QualityCheckPage: Page "BET FN Quality Check";
                    ItemContextRequiredErr: Label 'Item No. context is required to create a new Quality Check.', Comment = 'Shown when the factbox action is used without an item context.';
                begin
                    if Rec."Item No." = '' then
                        Error(ItemContextRequiredErr);

                    QualityCheckPage.InitializeNew(Rec."Item No.");
                    QualityCheckPage.RunModal();
                end;
            }
            action("Open Document")
            {
                Caption = 'Open Document';
                ToolTip = 'Open Document';
                Image = EditList;
                RunObject = page "BET FN Quality Check";
                RunPageLink = "No." = field("No.");
            }
        }
    }

}

