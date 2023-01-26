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
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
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
                    // beterna FD 21.06.17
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
