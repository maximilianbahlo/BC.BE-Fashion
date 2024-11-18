/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232579 "BET FN Model Assgd Colrs FactB"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 17.03.16 Editable = No
    // beterna YB 05.04.17  Farbenbild
    // beterna KWE 26.04.19 - Code-Isolierung: RGB Value OnAssistEdit() entfernt

    Caption = 'Assigned Colours';
    DataCaptionFields = "Item No.", "Colour Code";
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Colours Assigned";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Visible = false;
                }
                field(Picture; Rec.Picture)
                {
                    ToolTip = 'Specifies the Picture.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ToolTip = 'Specifies the RGB-Value.';
                    Visible = false;
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                    ToolTip = 'Specifies the RGB-Value (Red).';
                    Visible = false;
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                    ToolTip = 'Specifies the RGB-Value (Green).';
                    Visible = false;
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                    ToolTip = 'Specifies the RGB-Value (Blue).';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {

            action(Show)
            {
                Caption = 'Assigned Colours';
                ToolTip = 'Assigned Colours';
                Image = List;
                RunObject = page "BET FN Model Assigned Colours";
                RunPageLink = "Item No." = field("Item No.");
            }
            action("Season Colours")
            {
                Caption = 'Season Colours';
                ToolTip = 'Season Colours';
                Image = List;
                RunObject = page "BET FN Season Colours";
                RunPageLink = "Item No." = field("Item No."),
                                  "Colour Code" = field("Colour Code");
                RunPageView = sorting("Item No.", "Colour Code", "Season Code");
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Colour_LT: Record "BET FN Colour";
    begin
        if not Rec.Picture.HasValue() then begin  //beterna DAN 23.11.17
                                                  // beterna YB 05.04.17
            Colour_LT.Reset();
            if Colour_LT.Get(Rec."Colour Code") then begin
                Rec.Validate("RGB Value (Red)", Colour_LT."RGB Value (Red)");
                Rec.Validate("RGB Value (Green)", Colour_LT."RGB Value (Green)");
                Rec.Validate("RGB Value (Blue)", Colour_LT."RGB Value (Blue)");
            end;
        end;
    end;
}

