/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5407797 "BET FN Admeas Prod Rec Txt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Admeas. Prod. Rec. Text Lines';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "BET FN Admeas Prod Rec Txt";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(EditText)
            {
                Caption = 'Edit Text';
                ToolTip = 'Edit Text';
                Image = EditLines;
                ShortcutKey = 'Ctrl+E';

                trigger OnAction()
                begin
                    CurrPage.SaveRecord();
                    Rec.EditTextLines();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(EditText_Promoted; EditText)
                {
                }
            }
        }
    }
}
