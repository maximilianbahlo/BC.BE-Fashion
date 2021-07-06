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

    layout
    {
        area(content)
        {
            usercontrol(BETADDNumpad; "BET ADD Numpad")
            {
                ApplicationArea = All;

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
        CurrPage.BETADDNumpad.Value(Value);

        //Ein Datensatz wg. Lookup
        Rec.Init();
        Rec.Number := Value;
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
}

