/// <summary>
/// Example page how to use the Numpad controladdin.
/// Modules: [pmde] [controladdin]
/// </summary>
page 5407675 "BET FN MDE Numpad"
{
    Caption = 'MDE Numpad';
    PageType = Document;
    SourceTable = "Integer";
    SourceTableTemporary = true;
    UsageCategory = None;
    Editable = false;
    DataCaptionExpression = '';
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            usercontrol(BETADDNumpad; "BET ADD Numpad")
            {

                trigger OnReady()
                begin
                    InitializeNumpad();
                end;

                trigger OnValidate(Value: Decimal)
                begin
                    ValidateNumpad(Value);
                end;
            }
        }
    }

    actions
    { }

    var
        Value: Decimal;

    local procedure InitializeNumpad()
    begin
        // Business Central default: use region setting
        CurrPage.BETADDNumpad.Value(Value, GetCultureInfoName(WindowsLanguage()));

        //Ein Datensatz wg. Lookup
        Rec.Init();
        Rec.Number := Round(Value, 1);
        Rec.Insert();
    end;

    local procedure ValidateNumpad(NewValue: Decimal)
    begin
        Value := NewValue;
    end;

    /// <summary>
    /// Sets the initial value of the numpad.
    /// </summary>
    /// <param name="InitValue">The initial value of the numpad.</param>
    procedure SetInitValue(InitValue: Decimal)
    var
        RecordQtyLbl: Label 'Input quantity';
    begin
        CurrPage.Caption(RecordQtyLbl);
        Value := InitValue;
    end;

    /// <summary>
    /// Gets the current value of the numpad.
    /// </summary>
    /// <returns>The current value of the numpad.</returns>
    procedure GetValue(): Decimal
    begin
        exit(Value);
    end;

    /// <summary>
    /// Gets the culture information name.
    /// </summary>
    /// <param name="LanguageId">The current language id.</param>
    /// <returns>The name of the culture information.</returns>
    local procedure GetCultureInfoName(LanguageId: Integer): Text;
    var
        DotNetCultureInfo: Codeunit DotNet_CultureInfo;
    begin
        DotNetCultureInfo.GetCultureInfoById(LanguageId);
        exit(DotNetCultureInfo.Name());
    end;
}

