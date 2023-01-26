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
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(EditText)
            {
                ApplicationArea = All;
                Caption = 'Edit &Text';
                Tooltip = 'Edit &Text';
                Image = EditLines;
                ShortCutKey = 'Ctrl+E';

                trigger OnAction()
                begin
                    CurrPage.Update();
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
