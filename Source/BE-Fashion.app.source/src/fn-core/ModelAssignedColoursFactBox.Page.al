page 5232579 "Model Assigned Colours FactBox"
{
    // BEDAV USC 16.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 17.03.16 Editable = No
    // beterna YB 05.04.17  Farbenbild
    // beterna KWE 26.04.19 - Code-Isolierung: RGB Value OnAssistEdit() entfernt

    Caption = 'Model assigned Colours';
    DataCaptionFields = "Item No.", "Colour Code";
    Editable = false;
    PageType = ListPart;
    SourceTable = "Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    Visible = false;
                }
                field(Picture; Picture)
                {
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Colour Description"; "Colour Description")
                {
                    Visible = false;
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    Visible = false;
                }
                field("RGB Value"; "RGB Value")
                {
                    Visible = false;
                }
                field("RGB Value (Red)"; "RGB Value (Red)")
                {
                    Visible = false;
                }
                field("RGB Value (Green)"; "RGB Value (Green)")
                {
                    Visible = false;
                }
                field("RGB Value (Blue)"; "RGB Value (Blue)")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Colour")
            {
                Caption = '&Colour';
                action(New)
                {
                    Caption = 'New';
                    RunObject = Page "Model Assigned Colours";
                    RunPageLink = "Item No." = FIELD("Item No.");
                    RunPageMode = Create;
                    Visible = false;
                }
                action(Edit)
                {
                    Caption = 'Edit';
                    RunObject = Page "Model Assigned Colours";
                    RunPageLink = "Item No." = FIELD("Item No.");
                }
                separator(Action1117300001)
                {
                }
                action("&Season")
                {
                    Caption = '&Season';
                    RunObject = Page "Season Colour";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Colour Code" = FIELD("Colour Code");
                    RunPageView = SORTING("Item No.", "Colour Code", "Season Code");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Colour_LT: Record Colour;
    begin
        if not Rec.Picture.HasValue() then begin  //beterna DAN 23.11.17
                                                  // beterna YB 05.04.17
            Colour_LT.Reset();
            if Colour_LT.Get("Colour Code") then begin
                Validate("RGB Value (Red)", Colour_LT."RGB Value (Red)");
                Validate("RGB Value (Green)", Colour_LT."RGB Value (Green)");
                Validate("RGB Value (Blue)", Colour_LT."RGB Value (Blue)");
            end;
        end;
    end;
}

