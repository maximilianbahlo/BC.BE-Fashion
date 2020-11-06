/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407675 "MDE Numpad"
{
    Caption = 'MDE Numpad';
    PageType = Document;
    SourceTable = "Integer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            usercontrol(Numpad; "MDE Numpad")
            {

                trigger OnReady()
                begin
                    InitXpansionMDENumpad();
                end;

                trigger OnChange(Value: Decimal)
                begin
                    HandleXpansionMDENumpad(Value);
                end;
            }
        }
    }

    actions
    {
    }

    var
        InitValue_G: Text;
        Value_G: Text;
        RecordQtyLbl: Label 'Input quantity';

    local procedure InitXpansionMDENumpad()
    begin
        // CurrPage.Numpad.Initialize('value:' + InitValue_G + ',' + 'keypress:true');
    end;

    local procedure HandleXpansionMDENumpad(Value_P: Decimal)
    begin
        // if (Value_P <> '') then begin
        //     Value_G := Value_P;
        // end;
    end;


    procedure SetInitValue(InitValue_P: Decimal)
    begin
        InitValue_G := Format(InitValue_P);
        Value_G := InitValue_G;
        CurrPage.Caption := RecordQtyLbl;

        //Ein Datensatz wg. Lookup
        Rec.Init();
        Rec.Number := 1;
        Rec.Insert();
    end;


    procedure GetValue(): Decimal
    var
        ValueDec_L: Decimal;
    begin
        if Evaluate(ValueDec_L, Value_G) then
            exit(ValueDec_L)
        else
            exit(0);
    end;
}

