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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field(Text; Rec.Text)
                {
                }
            }
        }
    }

    actions
    {
    }
}
