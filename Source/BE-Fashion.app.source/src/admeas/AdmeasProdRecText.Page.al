page 5407797 "Admeas. Prod. Rec. Text"
{
    AutoSplitKey = true;
    Caption = 'Admeas. Prod. Rec. Text Lines';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Admeas. Prod. Rec. Text";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Description)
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
                Tooltip ='Edit &Text';
                Image = EditLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+E';

                trigger OnAction()
                begin
                    CurrPage.Update();
                    EditTextLines();
                end;
            }
        }
    }
}

