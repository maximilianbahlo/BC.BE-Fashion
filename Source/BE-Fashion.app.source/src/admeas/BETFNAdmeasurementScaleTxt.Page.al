/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138693 "BET FN Admeasurement Scale Txt"
{
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel
    //                      - Texteditor

    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Admeasurement Scale Text';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Admeasurement Scale Txt";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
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
                Visible = false;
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
                    // beterna FD 21.06.17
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
