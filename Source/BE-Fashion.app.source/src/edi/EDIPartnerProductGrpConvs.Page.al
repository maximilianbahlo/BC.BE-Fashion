/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407775 "EDI Partner Product Grp Convs"
{
    // BEDAV BL 10.03.2016 : erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'EDI Product Group Conversions';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "EDI Partner Product Group Conv";

    layout
    {
        area(content)
        {
            repeater(Control5079201)
            {
                ShowCaption = false;
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Allocation Type"; "Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Type.';
                }
                field("Allocation No."; "Allocation No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation No.';
                }
                field("EDI Partner Product Group"; "EDI Partner Product Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Product Group.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079202; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079203; Links)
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

