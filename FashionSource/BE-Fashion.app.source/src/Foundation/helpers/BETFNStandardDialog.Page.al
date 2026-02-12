/// <summary>
/// Page BET FN Standard Dialog (ID 5407579).
/// </summary>
page 5407579 "BET FN Standard Dialog"
{
    ApplicationArea = All;
    Caption = 'Standard Dialog Page';
    PageType = StandardDialog;
    Extensible = true;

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
    /// <summary>
    /// SetUpTextValue.
    /// </summary>
    /// <param name="SetVisibleText">Boolean.</param>
    /// <param name="SetCaptionValueText">Text.</param>
    /// <param name="SetValueText">Text.</param>
    procedure SetUpTextValue(SetVisibleText: Boolean; SetCaptionValueText: Text; SetValueText: Text)
    var
    begin
        VisibleText := SetVisibleText;
        ValueText := SetValueText;
        CaptionValueText := SetCaptionValueText;
    end;

    /// <summary>
    /// GetValueText.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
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
