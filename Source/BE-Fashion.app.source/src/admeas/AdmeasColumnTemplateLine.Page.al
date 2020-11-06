/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
page 5138699 "Admeas. Column Template Line"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Admeas. Column Template Line';
    PageType = List;
    SourceTable = "Admeas. Column Template Line";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field(Caption; Rec.Caption)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Caption.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Sequence; Rec.Sequence)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sequence.';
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
    }
}

//#pragma implicitwith restore

