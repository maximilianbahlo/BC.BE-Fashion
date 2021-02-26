/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079341 "BET FN Material Description"
{
    AutoSplitKey = true;
    Caption = 'Material Description';
    PageType = ListPart;
    SourceTable = "BET FN Material Description";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
    }

    actions
    {
    }
}
