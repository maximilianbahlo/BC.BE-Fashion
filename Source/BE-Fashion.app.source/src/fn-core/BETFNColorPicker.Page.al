/// <summary>
/// Page BET FN Color Picker (ID 5079337).
/// </summary>
page 5079337 "BET FN Color Picker"
{
    PageType = CardPart;
    UsageCategory = None;
    SourceTable = "BET FN Colour";

    layout
    {
        area(Content)
        {
            usercontrol(BETFNColorPicker; "BET ADD ColorPicker")
            {
                ApplicationArea = All;

                trigger OnReady()
                begin
                    CurrPage.BETFNColorPicker.SetFormat(Enum::"BET ADD ColorPicker Format"::RGB);
                end;

                trigger OnValidate(Red: Integer; Green: Integer; Blue: Integer)
                begin
                    Rec.Validate("RGB Value (Red)", Red);
                    Rec.Validate("RGB Value (Green)", Green);
                    Rec.Validate("RGB Value (Blue)", Blue);
                    Rec.Modify(true);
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