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

    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field(Caption; Rec.Caption)
                {
                    ToolTip = 'Specifies the Caption.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ToolTip = 'Specifies the Sequence.';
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

