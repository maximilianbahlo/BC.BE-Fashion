/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138699 "BET FN Admeas Col Tmplt Ln"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Admeas. Column Template Line';
    PageType = List;
    SourceTable = "BET FN Admeas Col Tmplt Ln";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field(Caption; Rec.Caption)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Sequence; Rec.Sequence)
                {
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
    }
}

