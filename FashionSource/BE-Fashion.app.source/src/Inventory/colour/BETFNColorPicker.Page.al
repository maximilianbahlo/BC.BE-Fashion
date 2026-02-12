/// <summary>
/// Page BET FN Color Picker (ID 5079337).
/// </summary>
page 5079337 "BET FN Color Picker"
{
    PageType = CardPart;
    UsageCategory = None;
    SourceTable = "BET FN Colour";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Colour" = r;

    layout
    {
        area(Content)
        {
            usercontrol(BETFNColorPicker; "BET ADD ColorPicker")
            {

                trigger OnReady()
                begin
                    CurrPage.BETFNColorPicker.SetFormat(Enum::"BET ADD ColorPicker Format"::RGB);
                end;

                trigger OnValidate(Red: Integer; Green: Integer; Blue: Integer)
                var
                    BETFNColour: Record "BET FN Colour";
                    Update: Boolean;
                begin
                    Update := false;
                    if BETFNColour.Get(Rec.Code) then begin
                        Update := (BETFNColour."RGB Value (Red)" <> Red) or
                       (BETFNColour."RGB Value (Green)" <> Green) or
                       (BETFNColour."RGB Value (Blue)" <> Blue);
                        if Update then begin
                            Rec.Validate("RGB Value (Red)", Red);
                            Rec.Validate("RGB Value (Green)", Green);
                            Rec.Validate("RGB Value (Blue)", Blue);
                            Rec.Modify(true);
                        end;
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.BETFNColorPicker.SetColorRGB(Rec."RGB Value (Red)", Rec."RGB Value (Green)", Rec."RGB Value (Blue)");
        CurrPage.BETFNColorPicker.SetFormat(Enum::"BET ADD ColorPicker Format"::RGB);
    end;
}