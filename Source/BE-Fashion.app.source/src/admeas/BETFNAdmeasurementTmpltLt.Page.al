/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138701 "BET FN Admeasurement Tmplt Lt"
{
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt

    ApplicationArea = All;
    Caption = 'Admeasurement Template View';
    CardPageId = "BET FN Admeasurement Template";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Admeasurement Template";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Template Name"; Rec."Template Name")
                {
                    ToolTip = 'Specifies the Template Name.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Gradin Size Run"; Rec."Gradin Size Run")
                {
                    ToolTip = 'Specifies the Gradin Size Run.';
                }
                field("Gradin Reference Size"; Rec."Gradin Reference Size")
                {
                    ToolTip = 'Specifies the Gradin Reference Size.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079200; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Source Table" = const(5138697),
                              "Source SystemId" = field(SystemId),
                              "Default Picture" = const(true);
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

