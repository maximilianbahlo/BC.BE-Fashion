/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5079341 "Material Description"
{
    AutoSplitKey = true;
    Caption = 'Material Description';
    PageType = ListPart;
    SourceTable = "Material Description";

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

//#pragma implicitwith restore

