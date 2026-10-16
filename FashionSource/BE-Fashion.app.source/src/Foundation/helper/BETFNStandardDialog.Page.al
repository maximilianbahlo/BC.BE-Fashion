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
            field(ValueDate; ValueDate)
            {
                Visible = VisibleDate;
                ToolTip = 'Specify a date value.';
                CaptionClass = CaptionValueDate;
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

    /// <summary>
    /// SetUpDateValue.
    /// </summary>
    /// <param name="SetVisibleDate">Boolean.</param>
    /// <param name="SetCaptionValueDate">Text.</param>
    /// <param name="SetValueDate">Date.</param>
    procedure SetUpDateValue(SetVisibleDate: Boolean; SetCaptionValueDate: Text; SetValueDate: Date)
    begin
        VisibleDate := SetVisibleDate;
        ValueDate := SetValueDate;
        CaptionValueDate := SetCaptionValueDate;
    end;

    /// <summary>
    /// GetValueDate.
    /// </summary>
    /// <returns>Return value of type Date.</returns>
    procedure GetValueDate(): Date
    begin
        exit(ValueDate);
    end;

    var
        VisibleText: Boolean;
        VisibleDate: Boolean;
        CaptionValueText: Text;
        CaptionValueDate: Text;
        ValueText: Text;
        ValueDate: Date;
}
