/// <summary>
/// [package]
/// Modules: 
/// </summary>
page 5407731 "BET FN Multipicking Colours"
{

    ApplicationArea = All;
    Caption = 'Multipicking Colours';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Multipicking Colour";
    UsageCategory = None;
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = 'AB#48769: Pending removal. Still referenced only by obsolete (Removed) Package Header/Archive fields and upgrade migration code.';
    ObsoleteTag = '28.2';

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Sequence; Rec.Sequence)
                {
                    Visible = false;
                }
                field(Picture; Rec."Picture Media")
                {
                }
                field("RGB Value"; Rec."RGB Value")
                {
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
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
                Visible = true;
            }
        }
    }

    actions
    {
    }

    procedure SetSelection(var MultipickingColour_PT: Record "BET FN Multipicking Colour")
    begin
        CurrPage.SetSelectionFilter(MultipickingColour_PT);
    end;
}

