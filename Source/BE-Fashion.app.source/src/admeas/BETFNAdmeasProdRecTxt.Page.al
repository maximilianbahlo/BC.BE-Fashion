/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5407797 "BET FN Admeas Prod Rec Txt"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+E';

                trigger OnAction()
                begin
                    CurrPage.Update();
                    Rec.EditTextLines();
                end;
            }
        }
    }
}

//#pragma implicitwith restore

