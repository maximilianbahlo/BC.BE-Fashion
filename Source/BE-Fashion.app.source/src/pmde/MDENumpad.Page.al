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
            usercontrol(Xpansion; "Beterna.NavAddins.Xpansion")
            {

                trigger ControlAddInReady()
                begin
                    InitXpansionMDENumpad();
                end;

                trigger XpansionControlEvent(nodeID: Text; eventName: Text; value: Text)
                begin
                    HandleXpansionMDENumpad(nodeID, eventName, value);
                end;

                trigger CloseRequested()
                begin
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
        XpansionElements_G: Option " ",CheckBox,RadioButton,PushButton,ToggleSwitch,TextInput,ComboBox,DropDown,Tab,Label,PutBox,NumPad;
        Dummy_G: Text;
        Height_G: Text;
        RecordQtyLbl: Label 'Input quantity';

    local procedure InitXpansionMDENumpad()
    begin
        CurrPage.Xpansion.AddElement(Format(XpansionElements_G::NumPad), Format(XpansionElements_G::NumPad), '', 'value:' + InitValue_G + ',' + 'keypress:true');
    end;

    local procedure HandleXpansionMDENumpad(NodeID_P: Text; EventName_P: Text; Value_P: Text)
    begin
        if (Value_P <> '') then begin
            Value_G := Value_P;
        end;
    end;


    procedure SetInitValue(InitValue_P: Decimal)
    begin
        InitValue_G := Format(InitValue_P);
        Value_G := InitValue_G;
        CurrPage.Caption := RecordQtyLbl;

        //Ein Datensatz wg. Lookup
        Init();
        Number := 1;
        Insert();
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

