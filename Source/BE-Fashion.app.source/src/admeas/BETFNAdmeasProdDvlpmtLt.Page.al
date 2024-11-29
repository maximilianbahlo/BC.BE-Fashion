/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138694 "BET FN Admeas Prod Dvlpmt Lt"
{
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt
    // beterna FD 21.06.17  - #859 Primärschlüssel

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Admeas. Prod. Development List';
    CardPageId = "BET FN Admeas Prod Dvlpmt";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Admeas Prod Dvlpmt";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Admeasurement Scale No."; Rec."Admeasurement Scale No.")
                {
                }
                field("Gradin Size Run"; Rec."Gradin Size Run")
                {
                }
                field("Gradin Reference Size"; Rec."Gradin Reference Size")
                {
                }
                field(Status; Rec.Status)
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079200; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Source Table" = const(5138689),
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

