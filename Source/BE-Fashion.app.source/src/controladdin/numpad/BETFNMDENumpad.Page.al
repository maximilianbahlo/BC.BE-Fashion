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

    layout
    {
        area(content)
        {
            usercontrol(Numpad; "BET FN Numpad")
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
        CurrPage.Numpad.Create();
        CurrPage.Numpad.Value(0);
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
        CurrPage.Numpad.Value(InitValue);

        //Ein Datensatz wg. Lookup
        Rec.Init();
        Rec.Number := 1;
        Rec.Insert();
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

