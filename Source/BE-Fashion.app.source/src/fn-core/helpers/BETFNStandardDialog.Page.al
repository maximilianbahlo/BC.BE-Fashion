page 5407579 "BET FN Standard Dialog"
{
    ApplicationArea = All;
    Caption = 'Standard Dialog Page';
    PageType = StandardDialog;

    layout
    {
        area(Content)
        {
            field(ValueText; ValueText)
            {
                Visible = VisibleText;
                ToolTip = 'Specify an value as text.';
                CaptionClass = CaptionValueText;
            }
        }
    }
    procedure SetUpTextValue(SetVisibleText: Boolean; SetCaptionValueText: Text; SetValueText: Text)
    var
    begin
        VisibleText := SetVisibleText;
        ValueText := SetValueText;
        CaptionValueText := SetCaptionValueText;
    end;

    procedure GetValueText(): Text
    var
    begin
        exit(ValueText);
    end;

    var
        VisibleText: Boolean;
        CaptionValueText: Text;
        ValueText: Text;
}
